From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document pinning nixpkgs in manual
Date: Thu, 10 Aug 2017 06:21:04 +0000
Message-ID: <27994.c321461854@nixpkgs.nixlore.dev>
In-Reply-To: <27994@nixpkgs.nixlore.dev>
References: <27994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27994#issuecomment-321461854
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adelbertc For GitHub, `nix-prefetch-url --unpack https://github.com/<owner>/<repo>/archive/<rev>.tar.gz >> file.nix`, not sure if there's a better way.
