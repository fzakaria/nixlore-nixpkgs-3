From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vis: 2016-10-09 -> 0.3
Date: Sun, 26 Mar 2017 22:19:31 +0000
Message-ID: <24356.c289321056@nixpkgs.nixlore.dev>
In-Reply-To: <24356@nixpkgs.nixlore.dev>
References: <24356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24356#issuecomment-289321056
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was using `:` instead of `;` to prefix the lua search path. This fix should be also backported.
