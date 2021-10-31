From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell --pure: non-POSIX locales do not work (by default)
Date: Sun, 31 Oct 2021 13:42:21 +0000
Message-ID: <21820.c955703461@nixpkgs.nixlore.dev>
In-Reply-To: <21820@nixpkgs.nixlore.dev>
References: <21820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21820#issuecomment-955703461
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a bit of experience with NixOS I now see that it's somewhat expected for nixpkgs packages not to always work if packages rely on NixOS to provide global variables like locales or runpaths for mesa and friends. Users of nixpkgs without NixOS need to fiddle with environment quite a bit anyway. Locales are not very special here.

Closing as INVALID.
