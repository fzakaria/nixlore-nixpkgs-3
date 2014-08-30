From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use mkDefault on NIX_PATH to make it easier to override
Date: Sat, 30 Aug 2014 14:53:13 +0000
Message-ID: <3444.c53960531@nixpkgs.nixlore.dev>
In-Reply-To: <3444@nixpkgs.nixlore.dev>
References: <3444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3444#issuecomment-53960531
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change sounds wrong as mkDefault property is only interpreted while merging options, but the NIX_PATH is not an option, but it is an attribute of the sessionVariable option.
