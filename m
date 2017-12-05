From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: networking cleanup
Date: Tue, 05 Dec 2017 14:08:51 +0000
Message-ID: <11529.c349314433@nixpkgs.nixlore.dev>
In-Reply-To: <11529@nixpkgs.nixlore.dev>
References: <11529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11529#issuecomment-349314433
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushing the current version maintained by SLNOS since #27688 now wants
to reimplement exactly the same thing.

The submodule bug still persists in the current nixos (this version has
an ugly workaround and no longer needs any help which didn't come), some
of the other changes of this branch were reimplemented in nixos in the
meantime.
