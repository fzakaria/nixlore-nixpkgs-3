From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] grass: fix build
Date: Thu, 07 Nov 2019 10:06:27 +0000
Message-ID: <72876.c551011088@nixpkgs.nixlore.dev>
In-Reply-To: <72876@nixpkgs.nixlore.dev>
References: <72876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72876#issuecomment-551011088
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@izorkin Does the binary work for you? Fails for me with:

```
$ grass76
Starting GRASS GIS...
ERROR: wxGUI requires wxPython. No module named wx
You can still use GRASS GIS modules in the command line or in Python.
ERROR: Error in GUI startup. See messages above (if any) and if necessary, please report this error to the GRASS developers.
On systems with package manager, make sure you have the right GUI package, probably named grass-gui, installed.
To run GRASS GIS in text mode use the --text flag.
Use '--help' for further options
     grass76 --help
See also: https://grass.osgeo.org/grass76/manuals/helptext.html
Exiting...
```
