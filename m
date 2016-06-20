From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GCC: darwin support
Date: Mon, 20 Jun 2016 14:59:00 +0000
Message-ID: <16355.c227167897@nixpkgs.nixlore.dev>
In-Reply-To: <16355@nixpkgs.nixlore.dev>
References: <16355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16355#issuecomment-227167897
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe? Darwin is using clang right now so I didn't think there would need to be a mass rebuild. Is that being caused by changing the builder.sh? Perhaps we could add a patchelf stub for Darwin.
