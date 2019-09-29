From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: init at 1.6.3
Date: Sun, 29 Sep 2019 10:30:20 +0000
Message-ID: <69384.c536280840@nixpkgs.nixlore.dev>
In-Reply-To: <69384@nixpkgs.nixlore.dev>
References: <69384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69384#issuecomment-536280840
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error when trying to build it:
```
searching for dependencies of /nix/store/jbbzpxz0k7ibhj4hjya7kr91sihifws1-mailspring-1.6.3/share/mailspring/resources/app.asar.unpacked/libscram.so.2.0.25
  libcrypto.so.1.0.0 -> not found!
builder for '/nix/store/v0vp01ppvgkbw0zzciqg8gfc5ya965fg-mailspring-1.6.3.drv' failed with exit code 1
error: build of '/nix/store/v0vp01ppvgkbw0zzciqg8gfc5ya965fg-mailspring-1.6.3.drv' failed
```
