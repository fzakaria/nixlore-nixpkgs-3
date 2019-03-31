From: "fenugrec" <fenugrec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freediag: init at unstable-2019-02-18
Date: Sun, 31 Mar 2019 00:45:32 +0000
Message-ID: <58594.c478301691@nixpkgs.nixlore.dev>
In-Reply-To: <58594@nixpkgs.nixlore.dev>
References: <58594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58594#issuecomment-478301691
X-GitHub-Login: fenugrec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah yeah, I have a new release "soon"... seriously just need to test it on my test ECUs before I package the release P)

Last changes probably shouldn't affect your distro packaging though.

[EDIT] P.S. you can probably safely drop the BUILDGUI option and thus the fltk dependency, I haven't ever heard of anyone actually using the gui succesfully in the 10 years I've been involved in freediag !
