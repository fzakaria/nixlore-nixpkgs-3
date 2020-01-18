From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No audio driver/MIDI devices present in Rosegarden
Date: Sat, 18 Jan 2020 18:12:14 +0000
Message-ID: <77988.c575924677@nixpkgs.nixlore.dev>
In-Reply-To: <77988@nixpkgs.nixlore.dev>
References: <77988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77988#issuecomment-575924677
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the console output when I start rosegarden:
```
[main] Qt translations not loaded.
[main] RG Translations not loaded.
[ActionFileClient] WARNING: ActionFileClient(" "App" ")::findAction: No such action as " "delete" "
[DecoyAction] getInstance(): WARNING: Using decoy action
[ActionFileClient] WARNING: ActionFileClient(" "App" ")::findAction: No such action as " "edit_cut" "
[DecoyAction] getInstance(): WARNING: Using decoy action
[ActionFileClient] WARNING: ActionFileClient(" "App" ")::findAction: No such action as " "rescale" "
[DecoyAction] getInstance(): WARNING: Using decoy action
[ActionFileClient] WARNING: ActionFileClient(" "App" ")::findAction: No such action as " "auto_split" "
[DecoyAction] getInstance(): WARNING: Using decoy action
[ActionFileClient] WARNING: ActionFileClient(" "App" ")::findAction: No such action as " "split_by_pitch" "
[DecoyAction] getInstance(): WARNING: Using decoy action
[ActionFileClient] WARNING: ActionFileClient(" "App" ")::findAction: No such action as " "split_by_recording" "
[DecoyAction] getInstance(): WARNING: Using decoy action
[ActionFileClient] WARNING: ActionFileClient(" "App" ")::findAction: No such action as " "split_at_time" "
[DecoyAction] getInstance(): WARNING: Using decoy action
[ActionFileClient] WARNING: ActionFileClient(" "App" ")::findAction: No such action as " "split_by_drum" "
[DecoyAction] getInstance(): WARNING: Using decoy action
[ActionFileClient] WARNING: ActionFileClient(" "App" ")::findAction: No such action as " "join_segments" "
[DecoyAction] getInstance(): WARNING: Using decoy action
[ActionFileClient] WARNING: ActionFileClient(" "App" ")::findAction: No such action as " "cut_range" "
[DecoyAction] getInstance(): WARNING: Using decoy action
[Composition] getTrackById( 0 ): WARNING: Track ID not found.
[Composition]   Available track ids are:
qt.qpa.xcb: QXcbConnection: XCB error: 8 (BadMatch), sequence: 569, resource id: 20971535, major code: 42 (SetInputFocus), minor code: 0
[MetronomeMapper] WARNING: ctor: No metronome for device  0
[MetronomeMapper] WARNING: ctor: No metronome for device  0
[RosegardenMainWindow] slotDisplayWarning(): MAIN WINDOW DISPLAY WARNING:  type  0  text "<h3>MIDI sequencing unavailable!</h3>"
do_connect: could not connect to socket
connect: No such file or directory
[NoteFontMap] startElement(): WARNING: Unable to load any of the fonts in "fughetta"
[NoteFontMap] startElement(): WARNING: Unable to load any of the fonts in "inkpen2,inkpen"
[NoteFontMap] startElement(): WARNING: Unable to load any of the fonts in "maestro"
[NoteFontMap] startElement(): WARNING: Unable to load any of the fonts in "opus"
[NoteFontMap] startElement(): WARNING: Unable to load any of the fonts in "petrucci"
[NoteFontMap] startElement(): WARNING: Unable to load any of the fonts in "sonata"
[NoteFontMap] startElement(): WARNING: Unable to load any of the fonts in "steinberg notation"
[NoteFontMap] startElement(): WARNING: Unable to load any of the fonts in "xinfonia"
```
