From: "ariscn" <ariscn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nix on Darwin
Date: Wed, 23 Sep 2015 23:25:32 +0000
Message-ID: <9215.c142758770@nixpkgs.nixlore.dev>
In-Reply-To: <9215@nixpkgs.nixlore.dev>
References: <9215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-142758770
X-GitHub-Login: ariscn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried again from my work laptop (no prior Nix install). `nix-channel --update works`, but `nix-env -qas` still fails with a long list of failures:
```
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/78rf1156ac5xq8gh33jjs61xk761jadi.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/q0y5yqjmxg8ixa665p0naw0kwn589959.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/b8vmfi804j32fagal16lxcabh420zdda.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/13w7qpgg6i6npbf692zy1bn56n2fyl33.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/almi2hmxj8qay77cfyrfmvv3nsmmr1kl.narinfo’ after 5 seconds...
<more like this>
```
