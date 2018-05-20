From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Sun, 20 May 2018 09:42:49 +0000
Message-ID: <40587.c390469280@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-390469280
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargo-vendor` and anything that depends on it is currently broken on master because of the [curl-sys build failure](https://hydra.nixos.org/build/74400163/nixlog/1).  I think we should merge this PR now since it fixes the build failure, and add documentation and polishing later.  @P-E-Meunier there is now a merge conflict.
