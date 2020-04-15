From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Wed, 15 Apr 2020 09:25:37 +0000
Message-ID: <84189.c613925791@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-613925791
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, this file could happen to get upgraded independently of peertube, which could break it without us noticing.
> 
> However, I _think_ I can do something to avoid having this yarn-packages.nix in the repository thanks for moretea’s work in yarn2nix : the nix file is generated almost deterministically from the content of the lock file, we would just have to turn this "almost" into a "completely" via a (possibly big but harmless for the issue you point) patch

Does this work without import from derivation?
