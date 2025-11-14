// Dynmaic NVA spawn while on firewatch 

// paramters [ _syncObjects]
params ["_syncObject", "_arrayName"];

// get the syncronizyed unit 
private _unitArray = [];

{
    // build array of unit classnames by parsing the classname out of the unit
    _unitArray pushBack typeOf _x;

    // delte the units to optimize performance 
    deleteVehicle _x;
    
} forEach synchronizedObjects _syncObject;

// make array available in missionNamespace 
missionNamespace setVariable [_arrayName, _unitArray, true];

// Debugging 

diag_log format ["saved %1 classnames as %2", count (missionNamespace getVariable _arrayName), _arrayName];