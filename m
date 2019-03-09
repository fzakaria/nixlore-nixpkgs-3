From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/reviewing-contributions: nix-review instead of nox-review
Date: Sat, 09 Mar 2019 10:09:59 +0000
Message-ID: <57076.c471164096@nixpkgs.nixlore.dev>
In-Reply-To: <57076@nixpkgs.nixlore.dev>
References: <57076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57076#issuecomment-471164096
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one more doc file:
```
$ rg nox-review doc
doc/submitting-changes.xml
354:   <title>Tested compilation of all pkgs that depend on this change using <command>nox-review</command></title>
359:    can be done using the nox utility. The <command>nox-review</command>
367:<screen>nix-shell -p nox --run "nox-review wip"</screen>
372:<screen>nix-shell -p nox --run "nox-review pr 12345"</screen>

doc/reviewing-contributions.xml
197:$ nix-shell -p nox --run "nox-review -k pr PRNUMBER"
```
