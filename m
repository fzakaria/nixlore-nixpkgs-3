From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sun, 28 Jun 2020 10:23:32 +0000
Message-ID: <79370.c650730380@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-650730380
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and added suggestions. Tested lightly on my armv7 notebook, will test with rPI later as my room is too hot right now for cross compiling :)

I've tried to make a NixOS test for this but it seems a bit contrived - build a VM with overlay applied and just boot it (and only applicable to `armv7l/aarch64`). Maybe we can expose few examples for Hydra to build instead but that also requires some restructuring I think.
