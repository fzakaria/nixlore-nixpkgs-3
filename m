From: "sztupi" <sztupi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Crashplan
Date: Tue, 18 Nov 2014 13:33:38 +0000
Message-ID: <4282.c63470972@nixpkgs.nixlore.dev>
In-Reply-To: <4282@nixpkgs.nixlore.dev>
References: <4282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4282#issuecomment-63470972
X-GitHub-Login: sztupi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric yes, I use it to back up user files (incl. some database files) between multiple private computers & crashplan cloud.

so far all the backup/restore scenarios I needed worked as expected on nixos too (restoring file backed up from a nixos installation, and restoring from backups to nixos), but haven't tested all possibilities extensively. One caveat: you seem to always need the then-current version installed.
