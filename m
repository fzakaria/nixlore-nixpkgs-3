From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.16.0 -> 1.20.0
Date: Fri, 02 Feb 2018 22:55:47 +0000
Message-ID: <34454.c362732906@nixpkgs.nixlore.dev>
In-Reply-To: <34454@nixpkgs.nixlore.dev>
References: <34454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34454#issuecomment-362732906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34454&attempt_id=c902ab11-1cb2-4d3b-9d65-b9fda2850585)

Partial log (click to expand)
```
/nix/store/awgl649r9vsl7r9ah0r6cbq48in319fi-cups-filters-1.20.0/lib/cups/filter/.vectortobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/awgl649r9vsl7r9ah0r6cbq48in319fi-cups-filters-1.20.0/lib/cups/filter/.vectortopdf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/awgl649r9vsl7r9ah0r6cbq48in319fi-cups-filters-1.20.0/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/awgl649r9vsl7r9ah0r6cbq48in319fi-cups-filters-1.20.0/lib/cups/filter/.rastertopclm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/awgl649r9vsl7r9ah0r6cbq48in319fi-cups-filters-1.20.0/lib/cups/filter/.imagetops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/awgl649r9vsl7r9ah0r6cbq48in319fi-cups-filters-1.20.0/lib/cups/filter/.musicxmltobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/awgl649r9vsl7r9ah0r6cbq48in319fi-cups-filters-1.20.0/lib/cups/filter/.texttops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-cups-filters-1.20.0.drv-0 in /nix/store/awgl649r9vsl7r9ah0r6cbq48in319fi-cups-filters-1.20.0...
moving /nix/store/awgl649r9vsl7r9ah0r6cbq48in319fi-cups-filters-1.20.0/sbin/* to /nix/store/awgl649r9vsl7r9ah0r6cbq48in319fi-cups-filters-1.20.0/bin
/nix/store/awgl649r9vsl7r9ah0r6cbq48in319fi-cups-filters-1.20.0
```
