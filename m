From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.31.1 -> 3.31.2
Date: Mon, 26 Nov 2018 19:30:40 +0000
Message-ID: <51074.c441766756@nixpkgs.nixlore.dev>
In-Reply-To: <51074@nixpkgs.nixlore.dev>
References: <51074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51074#issuecomment-441766756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51074&attempt_id=87c57aa3-17ca-43a8-8bbf-d34a8ca037c0)

Attempted: mopidy-iris

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/mbf920qmnj6njqgnk9m74np0pjmbisg5-Mopidy-Iris-3.31.2
/nix/store/mbf920qmnj6njqgnk9m74np0pjmbisg5-Mopidy-Iris-3.31.2/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/mbf920qmnj6njqgnk9m74np0pjmbisg5-Mopidy-Iris-3.31.2...
Found duplicated packages in closure for dependency 'tornado':
  tornado 4.5.3 (/nix/store/kmfa8k4pdslpqrwhjdv7m09ixfkrryr5-python2.7-tornado-4.5.3/lib/python2.7/site-packages)
  tornado 5.1 (/nix/store/865yhm74nfj4cr7kpzfqjgzpsbg3c720-python2.7-tornado-5.1/lib/python2.7/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
builder for '/nix/store/sjj3kwkbrgp0iyvgy8g0j4c7iw7iadpi-Mopidy-Iris-3.31.2.drv' failed with exit code 1
error: build of '/nix/store/sjj3kwkbrgp0iyvgy8g0j4c7iw7iadpi-Mopidy-Iris-3.31.2.drv' failed
```
