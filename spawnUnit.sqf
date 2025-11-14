// params [_syncobject, arrayName, numUnits, maxUnits, unitSide]

params["_syncObject", "_arrayName", "_numUnit", "_maxUnit", "_unitSide", "_moveCords"];

private _spawnedUnits = 0;

// wait for the _arrayName array to exist before getting the classnames from the array
//waitUntil {count (missionNamespace getVariable _arrayName) > 1};
sleep 10;

diag_log format ["spawning %1 units from array name %2", _numUnit, _arrayName];

// get the unit classname from the namespace,
_unitArray = missionNamespace getVariable _arrayName;

// get the synchronizedObjects that are syncronized to the syncObject 
_spawnLocations = synchronizedObjects _syncObject;

// loop to spawn units until the numUnits is reached - will spawn at random locaion
while {_spawnedUnits < _numUnit} do {
    private _newGroup = createGroup [_unitSide, true];
    private _spawnPoints = getPos selectRandom _spawnLocations;
    private _randomGroupNumber = ceil(random _maxUnit);
    
    if (_randomGroupNumber > (_numUnit - _spawnedUnits)) then {
        _randomGroupNumber = _numUnit - _spawnedUnits;  
    };

    for [{_i= 0}, {_i < _randomGroupNumber}, {_i = _i + 1}] do {
        
        // create unit
        private _newUnit = _newGroup createUnit [selectRandom _unitArray, _spawnPoints, [], 1.5, "NONE"];
    
        // set the location of the unit
        _newUnit setPosASL _spawnPoints;
        
        _newGroup move position _moveCords;
    };
    _spawnedUnits = _spawnedUnits + (count units _newGroup);
};


//debug log 
diag_log format ["spawning complete: spawned %1 units", _spawnedUnits];