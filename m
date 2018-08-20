From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskell: disable library profiling for static executables
Date: Mon, 20 Aug 2018 23:23:15 +0000
Message-ID: <45406.c414495695@nixpkgs.nixlore.dev>
In-Reply-To: <45406@nixpkgs.nixlore.dev>
References: <45406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45406#issuecomment-414495695
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming the label `10.rebuild-linux: 101-500` means that between 101 and 500 packages will be rebuild by this I think it's better if I base this on the [haskell-updates](https://github.com/NixOS/nixpkgs/tree/haskell-updates) branch so that those packages get build before this merges in `master`.
