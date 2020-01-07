From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build LLDB in Android SDK failed: libssl and libcrypto not found
Date: Tue, 07 Jan 2020 06:12:53 +0000
Message-ID: <76925.c571451340@nixpkgs.nixlore.dev>
In-Reply-To: <76925@nixpkgs.nixlore.dev>
References: <76925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76925#issuecomment-571451340
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing openssl with openssl_1_0_2 should fix it here:

https://github.com/NixOS/nixpkgs/blob/ddcaa0cd2f20eefbb79818132c3215678d68d260/pkgs/development/mobile/androidenv/lldb.nix#L6
