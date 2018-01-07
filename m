From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbladeRF: 1.4.0 -> 1.9.0
Date: Sun, 07 Jan 2018 21:05:15 +0000
Message-ID: <33551.r87110079@nixpkgs.nixlore.dev>
In-Reply-To: <33551@nixpkgs.nixlore.dev>
References: <33551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33551#pullrequestreview-87110079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  libusb v1.0.18 is required in OS X.  Please update libusb.Detected version:
  0.0.0



-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-libbladeRF-v1.9.0.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-libbladeRF-v1.9.0.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/7bclmzcnddypzsqddlvz924wy23c7g30-libbladeRF-v1.9.0.drv' failed with exit code 1
error: build of '/nix/store/7bclmzcnddypzsqddlvz924wy23c7g30-libbladeRF-v1.9.0.drv' failed
```
