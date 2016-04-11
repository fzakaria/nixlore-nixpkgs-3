From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Live environment with nix store included in initrd
Date: Mon, 11 Apr 2016 12:51:01 +0000
Message-ID: <14538.c208324119@nixpkgs.nixlore.dev>
In-Reply-To: <14538@nixpkgs.nixlore.dev>
References: <14538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14538#issuecomment-208324119
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next phase I was going to work on was actually removing use of the squashfs and just putting the /nix contents directly into the initrd. @bobvanderlinden, do you think that would be possible?
