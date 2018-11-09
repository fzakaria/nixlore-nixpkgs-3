From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_wrapper: 1.1.3 -> 1.1.5
Date: Fri, 09 Nov 2018 15:37:02 +0000
Message-ID: <50023.c437397057@nixpkgs.nixlore.dev>
In-Reply-To: <50023@nixpkgs.nixlore.dev>
References: <50023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50023#issuecomment-437397057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50023&attempt_id=9df7dc1d-3186-4b4c-a4ff-9158f37c5b34)

Attempted: autofs5, sssd

Partial log (click to expand)
```
shrinking /nix/store/8yfh1gzdzsamsbd812gx3zakn1xj4s4r-autofs-5.1.4/lib/autofs/lookup_userhome.so
shrinking /nix/store/8yfh1gzdzsamsbd812gx3zakn1xj4s4r-autofs-5.1.4/lib/autofs/lookup_program.so
shrinking /nix/store/8yfh1gzdzsamsbd812gx3zakn1xj4s4r-autofs-5.1.4/lib/autofs/lookup_file.so
shrinking /nix/store/8yfh1gzdzsamsbd812gx3zakn1xj4s4r-autofs-5.1.4/sbin/automount
gzipping man pages under /nix/store/8yfh1gzdzsamsbd812gx3zakn1xj4s4r-autofs-5.1.4/share/man/
patching script interpreter paths in /nix/store/8yfh1gzdzsamsbd812gx3zakn1xj4s4r-autofs-5.1.4
checking for references to /build in /nix/store/8yfh1gzdzsamsbd812gx3zakn1xj4s4r-autofs-5.1.4...
moving /nix/store/8yfh1gzdzsamsbd812gx3zakn1xj4s4r-autofs-5.1.4/sbin/* to /nix/store/8yfh1gzdzsamsbd812gx3zakn1xj4s4r-autofs-5.1.4/bin
/nix/store/8yfh1gzdzsamsbd812gx3zakn1xj4s4r-autofs-5.1.4
/nix/store/qhs76ghq5220zi0kvq5fb8j2r68vlgfq-sssd-1.16.2
```
