From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat: init at 2.1.26
Date: Tue, 13 Sep 2016 15:39:54 +0000
Message-ID: <18554.c246724217@nixpkgs.nixlore.dev>
In-Reply-To: <18554@nixpkgs.nixlore.dev>
References: <18554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18554#issuecomment-246724217
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 judging from the description of this package it seems it is an application, and not a Python library. Or is it both? If it is used as an application only, it needs to be moved outside of `python-packages.nix`.
