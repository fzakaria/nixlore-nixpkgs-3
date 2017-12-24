From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: 0.23.1 -> 0.24.1
Date: Sun, 24 Dec 2017 18:14:23 +0000
Message-ID: <33029.r85446598@nixpkgs.nixlore.dev>
In-Reply-To: <33029@nixpkgs.nixlore.dev>
References: <33029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33029#pullrequestreview-85446598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
cp: cannot stat '/usr/local/lib/libyaml.a': No such file or directory
chmod: cannot access 'libyaml.a': No such file or directory
/nix/store/1zk2mkvfhk6p1dgf4ac1vkmb05fmhbbw-crystal-0.24.1/bin/crystal build --release -o bin/shards src/shards.cr 
gzip -c bin/shards > shards-0.7.2_darwin_x86_64.gz
installing
post-installation fixup
stripping (with flags -S) in /nix/store/fvmbzvbbr9zg1i3i773r0w3sjnasd3mc-shards-0.7.2/bin 
patching script interpreter paths in /nix/store/fvmbzvbbr9zg1i3i773r0w3sjnasd3mc-shards-0.7.2
/nix/store/fvmbzvbbr9zg1i3i773r0w3sjnasd3mc-shards-0.7.2
/nix/store/1zk2mkvfhk6p1dgf4ac1vkmb05fmhbbw-crystal-0.24.1
```
