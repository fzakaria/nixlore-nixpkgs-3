From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-client: 6.1.5 -> 6.1.6
Date: Thu, 15 Mar 2018 14:10:47 +0000
Message-ID: <37111.c373388736@nixpkgs.nixlore.dev>
In-Reply-To: <37111@nixpkgs.nixlore.dev>
References: <37111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37111#issuecomment-373388736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37111&attempt_id=aa00d06b-7367-49e2-8c62-d93a347a3e1a)

Attempted: seafile-client

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/304wh7gzixm9as2wa2b619jcimn0837k-seafile-client-6.1.6
shrinking /nix/store/304wh7gzixm9as2wa2b619jcimn0837k-seafile-client-6.1.6/bin/.seafile-applet-wrapped
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/304wh7gzixm9as2wa2b619jcimn0837k-seafile-client-6.1.6/bin 
patching script interpreter paths in /nix/store/304wh7gzixm9as2wa2b619jcimn0837k-seafile-client-6.1.6
checking for references to /tmp/nix-build-seafile-client-6.1.6.drv-0 in /nix/store/304wh7gzixm9as2wa2b619jcimn0837k-seafile-client-6.1.6...
postPatchMkspecs
postPatchMkspecs
/nix/store/304wh7gzixm9as2wa2b619jcimn0837k-seafile-client-6.1.6
```
