From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: 2.30.0 -> 2.32.0
Date: Fri, 15 Mar 2019 20:59:33 +0000
Message-ID: <57703.c473439192@nixpkgs.nixlore.dev>
In-Reply-To: <57703@nixpkgs.nixlore.dev>
References: <57703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57703#issuecomment-473439192
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how the corner cases are handled by Nix on macOS — so I am not sure if the builder tries to create the same directory twice without `-p`, or if it was there because of an interrupted/out-of-resources build.
