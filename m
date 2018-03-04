From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gnome3: semi-automated update
Date: Sun, 04 Mar 2018 21:15:26 +0000
Message-ID: <36309.c370264715@nixpkgs.nixlore.dev>
In-Reply-To: <36309@nixpkgs.nixlore.dev>
References: <36309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36309#issuecomment-370264715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36309&attempt_id=f40f6cea-eef1-4861-a826-68d3e0df5c06)

Partial log (click to expand)
```
gzipping man pages under /nix/store/yyjda7jfdi6kk01kv8asj0q5f2zczakp-rhythmbox-3.4.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yyjda7jfdi6kk01kv8asj0q5f2zczakp-rhythmbox-3.4.2/lib  /nix/store/yyjda7jfdi6kk01kv8asj0q5f2zczakp-rhythmbox-3.4.2/libexec  /nix/store/yyjda7jfdi6kk01kv8asj0q5f2zczakp-rhythmbox-3.4.2/bin
patching script interpreter paths in /nix/store/yyjda7jfdi6kk01kv8asj0q5f2zczakp-rhythmbox-3.4.2
checking for references to /build in /nix/store/yyjda7jfdi6kk01kv8asj0q5f2zczakp-rhythmbox-3.4.2...
/nix/store/svab1023gy3z2zdbfimhr4iwglb5wmn8-gexiv2-0.10.8
/nix/store/yfpcx307i5krg6znidz38cd6mnsarh31-libgee-0.20.1
/nix/store/859z1klcyr4241rl5km28r854d5x8jvf-libgepub-0.5.3
/nix/store/yyjda7jfdi6kk01kv8asj0q5f2zczakp-rhythmbox-3.4.2
/nix/store/7kmqkc2lislacl86fk3b5v75fwfl7hwx-shotwell-0.27.4
```
