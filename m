From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: R: add needed inputs and flags
Date: Sun, 24 Jan 2016 05:09:13 +0000
Message-ID: <10623.c174254545@nixpkgs.nixlore.dev>
In-Reply-To: <10623@nixpkgs.nixlore.dev>
References: <10623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10623#issuecomment-174254545
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre -- adding `gfortran` and `gettext` to the default inputs used by `buildRPackage` fixed this and many similar issues for me.
