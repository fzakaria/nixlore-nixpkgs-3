From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cb2bib: 1.9.8 -> 1.9.9
Date: Tue, 25 Sep 2018 16:19:04 +0000
Message-ID: <47338.c424409053@nixpkgs.nixlore.dev>
In-Reply-To: <47338@nixpkgs.nixlore.dev>
References: <47338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47338#issuecomment-424409053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47338&attempt_id=b85506d8-6274-4263-8e24-95ac62ab5437)

Attempted: cb2bib

Partial log (click to expand)
```
/nix/store/j36yc8sfm81cq4inix82l8mfm82yapb3-cb2bib-1.9.9/share/cb2bib/c2btools/bib2pdf: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/j36yc8sfm81cq4inix82l8mfm82yapb3-cb2bib-1.9.9/share/cb2bib/c2btools/ris2bib: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/j36yc8sfm81cq4inix82l8mfm82yapb3-cb2bib-1.9.9/share/cb2bib/c2btools/isi2bib: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/j36yc8sfm81cq4inix82l8mfm82yapb3-cb2bib-1.9.9/bin/c2bciter: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/j36yc8sfm81cq4inix82l8mfm82yapb3-cb2bib-1.9.9/bin/c2bimport: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/j36yc8sfm81cq4inix82l8mfm82yapb3-cb2bib-1.9.9...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/j36yc8sfm81cq4inix82l8mfm82yapb3-cb2bib-1.9.9
```
