From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC compilation results are not deterministic
Date: Sat, 04 Oct 2014 19:40:38 +0000
Message-ID: <3851.c57916227@nixpkgs.nixlore.dev>
In-Reply-To: <3851@nixpkgs.nixlore.dev>
References: <3851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3851#issuecomment-57916227
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now believe that this is yet another symptom of our beloved "GHC produces non-deterministic build outputs" trait that has gotten far more frequent now that `--make` concurrency is enabled in our builds. I think there is just nothing we can do about this except wait for GHC 7.10.x, which is supposed to remedy that issue. :-(
