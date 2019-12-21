From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LastPass extension not working with FF 71.
Date: Sat, 21 Dec 2019 20:02:16 +0000
Message-ID: <75818.c568207625@nixpkgs.nixlore.dev>
In-Reply-To: <75818@nixpkgs.nixlore.dev>
References: <75818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75818#issuecomment-568207625
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have indeed - built Firefox from this branch https://github.com/pbogdan/nixpkgs/tree/ff71-patch-udpate which at the time was based on top of latest release-19.09. The relevant commit is fc982fc5b0c963ed8b9bd16c7eccf427a661b13e. It's a diff of a diff which makes things confusing so to clarify I simply swapped the existing `fix-ff71-lto.patch` with https://bugzilla.mozilla.org/show_bug.cgi?id=1601707 -> CTRL-F -> pascalc : approval-mozilla-release-

At the very least it makes LastPass usable for me; I have that build still sitting around so I would be willing to check / test other extensions or issues that were encountered previously.
