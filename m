From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkg-config needs prefixes and wrappper like cc and binutils
Date: Sun, 26 Apr 2020 20:21:13 +0000
Message-ID: <86077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86077
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pkg-config needs a wrapper, so we we have `${target-prefix}` pkg-config and `BUILD_PKG_CONFIG_PATH` environment variables.

CC @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86077
