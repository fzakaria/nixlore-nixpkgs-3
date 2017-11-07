From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv failing to build
Date: Tue, 07 Nov 2017 20:25:17 +0000
Message-ID: <31369.c342610985@nixpkgs.nixlore.dev>
In-Reply-To: <31369@nixpkgs.nixlore.dev>
References: <31369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31369#issuecomment-342610985
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your output doesn't show the actual error.  That would be above, or you can retrieve it by `nix-store --read-log /home/ryadav/opt/nix/store/m0m8aa3dw0drzbb7m3qk39yabizsk3qm-libuv-1.15.0.drv`

Using sandboxing might help to avoid (many) errors if you build yourself, but I understand it's harder to set up on non-NixOS...
