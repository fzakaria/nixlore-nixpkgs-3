From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.10.0 -> 0.11.0
Date: Sun, 10 Nov 2019 22:47:19 +0000
Message-ID: <73104.c552243349@nixpkgs.nixlore.dev>
In-Reply-To: <73104@nixpkgs.nixlore.dev>
References: <73104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73104#issuecomment-552243349
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Yeah, it's looking like a bit of a hassle. We can just do as I suggested as an alternative in https://github.com/NixOS/nixpkgs/pull/73104/commits/a09e3e20cac6dd13f23799c9152003628c6538d9, which is to drop that commit and just disable checkPhase. We can communicate with upstream.
