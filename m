From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel-config: enable vanilla PaX ports
Date: Wed, 07 Dec 2016 06:14:55 +0000
Message-ID: <20965.c265365145@nixpkgs.nixlore.dev>
In-Reply-To: <20965@nixpkgs.nixlore.dev>
References: <20965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20965#issuecomment-265365145
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this ends up being accepted, I'll have to take it into account for the grsec kernel; I have not looked into what happens when both HARDENED_USERCOPY and PAX_USERCOPY are enabled at the same time (which they are now).
