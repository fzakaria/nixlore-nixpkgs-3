From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between btrfs-progs and dosfstools, prevents nixos-rebuild
Date: Tue, 26 Feb 2019 21:41:25 +0000
Message-ID: <56432.c467625439@nixpkgs.nixlore.dev>
In-Reply-To: <56432@nixpkgs.nixlore.dev>
References: <56432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56432#issuecomment-467625439
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably from 5cc63776472effb04ad3a472e48e37577243c133. I think we can just do ```ignoreCollisions = true``` in the buildEnv.

/cc @hyperfekt
