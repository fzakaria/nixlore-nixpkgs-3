From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcMIDI: 2017.06.10 -> 2017.11.27
Date: Tue, 05 Dec 2017 14:56:14 +0000
Message-ID: <32281.c349328396@nixpkgs.nixlore.dev>
In-Reply-To: <32281@nixpkgs.nixlore.dev>
References: <32281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32281#issuecomment-349328396
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to master in 601c895bc13fd2c60db2f9dab59c741c4693a4c4. Thanks!

About the renaming I think it would mean that people installing through `nix-env -i` would miss out. I'm not exactly certain how `nix-env -u` works, though, since I've always used the attribute name to install packages. Not sure if it is worth it if it is purely a cosmetic change.
