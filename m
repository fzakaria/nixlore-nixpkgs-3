From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Fri, 19 Jun 2026 13:18:00 +0000
Message-ID: <475318.rc3442719889@nixpkgs.nixlore.dev>
In-Reply-To: <475318.rc3441371663@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev> <475318.rc3441371663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#discussion_r3442719889
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260619131800.e8e-7Mlu7XjYyWcHzSHKzqtriwFdlseKujCQgjoj8zk@z>

> diff --git a/pkgs/by-name/wa/waterfox-unwrapped/package.nix b/pkgs/by-name/wa/waterfox-unwrapped/package.nix

Hm... I can't find anything that we are either not setting or that is not really needed. Please prove me wrong. 

>  Otherwise this will just be mostly rebranded Firefox.

Almost all of the changes are in tree and not set in `mozconfig`.
