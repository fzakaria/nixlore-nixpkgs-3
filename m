From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: backport the new Go infrastructure to release 19.03
Date: Mon, 18 Mar 2019 09:55:08 +0000
Message-ID: <57805.c473842209@nixpkgs.nixlore.dev>
In-Reply-To: <57805@nixpkgs.nixlore.dev>
References: <57805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57805#issuecomment-473842209
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit for the backport it might be better to skip migration of existing packages and only backport the function/documentation itself.
