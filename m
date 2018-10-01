From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-landscape: 0.2.0 -> 0.2.1
Date: Mon, 01 Oct 2018 21:42:33 +0000
Message-ID: <47611.c426073162@nixpkgs.nixlore.dev>
In-Reply-To: <47611@nixpkgs.nixlore.dev>
References: <47611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47611#issuecomment-426073162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47611&attempt_id=365a5397-225c-4325-9e83-bc7b5a593639)

Attempted: terraform-landscape

Partial log (click to expand)
```
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bkd1p3v0ix2pkgicxxqxqa0v4512lak7-ruby2.5.1-terraform_landscape-0.2.1
patching script interpreter paths in /nix/store/bkd1p3v0ix2pkgicxxqxqa0v4512lak7-ruby2.5.1-terraform_landscape-0.2.1
/nix/store/bkd1p3v0ix2pkgicxxqxqa0v4512lak7-ruby2.5.1-terraform_landscape-0.2.1/lib/ruby/gems/2.5.0/gems/terraform_landscape-0.2.1/bin/landscape: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/w2qgcck5ams1h0d5ydmaz8yfq4c1az87-ruby-2.5.1/bin/ruby"
checking for references to /build in /nix/store/bkd1p3v0ix2pkgicxxqxqa0v4512lak7-ruby2.5.1-terraform_landscape-0.2.1...
building '/nix/store/bkparsfhyl5l9nlkhlq9hcnms0b9wkkg-terraform_landscape-0.2.1.drv'...
created 29 symlinks in user environment
building '/nix/store/ap83nxap5kdi2zhjcd06sl0vy9pxw73w-terraform_landscape-0.2.1.drv'...
/nix/store/sa08zfyf7sdazyddyw0cil3gdrdxr8ga-terraform_landscape-0.2.1
```
