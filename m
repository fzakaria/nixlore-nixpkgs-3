From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc fail to build on Darwin
Date: Thu, 28 Apr 2016 02:33:25 +0000
Message-ID: <15031.c215290981@nixpkgs.nixlore.dev>
In-Reply-To: <15031@nixpkgs.nixlore.dev>
References: <15031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15031#issuecomment-215290981
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should try to update channel and install rust then. Channel just updated with rustc binaries. Build succeeds on Hydra: https://hydra.nixos.org/job/nixpkgs/trunk/rustc.x86_64-darwin.

I saw those test failures too, but somehow they disappeared for me so I have no idea what is happening :)
