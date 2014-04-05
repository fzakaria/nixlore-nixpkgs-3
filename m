From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation about single-user mode and read-only /nix/store
Date: Sat, 05 Apr 2014 20:51:04 +0000
Message-ID: <2126.c39650463@nixpkgs.nixlore.dev>
In-Reply-To: <2126@nixpkgs.nixlore.dev>
References: <2126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2126#issuecomment-39650463
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# chgrp nixbld /nix/store

chgrp: changing group of ‘/nix/store’: Read-only file system

On Sat, Apr 5, 2014 at 10:34 PM, Shea Levy notifications@github.com wrote:

> Is this true? I thought chrgrp would work fine on /nix/store, just not on
> any subdirectory.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2126#issuecomment-39650029
> .

## 

www.debian.org - The Universal Operating System
