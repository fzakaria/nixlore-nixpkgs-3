From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: 6.7.15 -> 6.7.21
Date: Thu, 17 Dec 2026 16:56:41 +0000
Message-ID: <603663.c7813649810@nixpkgs.nixlore.dev>
In-Reply-To: <603663@nixpkgs.nixlore.dev>
References: <603663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603663#issuecomment-7813649810
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not very explicit, but it seems like upstream has moved to PHP 8.6 in v6.7.18.
At least their docker image is using 8.6 now:
https://github.com/firefly-iii/base-image/blob/8b8cc426066cb3ff517b24ca3ee3c71481940d84/Dockerfile.web#L4

Can you update too?
