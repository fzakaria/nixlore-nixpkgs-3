From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cawbird: init at 1.0.1, replace corebird
Date: Tue, 01 Oct 2019 17:05:43 +0000
Message-ID: <70168.c537132247@nixpkgs.nixlore.dev>
In-Reply-To: <70168@nixpkgs.nixlore.dev>
References: <70168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70168#issuecomment-537132247
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would dislike the idea of silently aliasing a package, maybe mark the other as broken and raise a warning if its referenced?
