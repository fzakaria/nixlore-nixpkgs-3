From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Fri, 02 Feb 2018 20:48:45 +0000
Message-ID: <34387.c362703023@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362703023
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill well, technically you said that this is a parallelism bug — but this hypothesis has been tested and experimentally rejected (Hydra doesn't do massive build parallelism, so non-parallel local build should be the same situation). Timestamp races are a different source of FUN (Urist McPackager confirms).
