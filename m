From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: only on Linux
Date: Sun, 01 Apr 2018 03:27:44 +0000
Message-ID: <38280.c377740910@nixpkgs.nixlore.dev>
In-Reply-To: <38280@nixpkgs.nixlore.dev>
References: <38280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38280#issuecomment-377740910
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible that `p.meta.available or true` in `lib/meta.nix` is a mistake. It looks backwards to me.
