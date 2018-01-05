From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttfautohint: 1.7 -> 1.8.1
Date: Fri, 05 Jan 2018 09:53:33 +0000
Message-ID: <33294.r86858865@nixpkgs.nixlore.dev>
In-Reply-To: <33294@nixpkgs.nixlore.dev>
References: <33294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33294#pullrequestreview-86858865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
    linked by target "mariadbclient" in directory /tmp/nix-build-mariadb-connector-c-2.3.4.drv-0/mariadb-connector-c-2.3.4-src/libmariadb
    linked by target "libmariadb" in directory /tmp/nix-build-mariadb-connector-c-2.3.4.drv-0/mariadb-connector-c-2.3.4-src/libmariadb

-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-mariadb-connector-c-2.3.4.drv-0/mariadb-connector-c-2.3.4-src/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-mariadb-connector-c-2.3.4.drv-0/mariadb-connector-c-2.3.4-src/build/CMakeFiles/CMakeError.log".
builder for ‘/nix/store/91q9srsmgza1x00r6khvj2i9lq2adwlw-mariadb-connector-c-2.3.4.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/39ph34dihy7iyhmzh8j665il5jmvqggs-qtbase-5.9.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/78asf7f9z24cn1rdfsjnbjlpci04l50k-ttfautohint-1.8.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/78asf7f9z24cn1rdfsjnbjlpci04l50k-ttfautohint-1.8.1.drv’ failed
```
