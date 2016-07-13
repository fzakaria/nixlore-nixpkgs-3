From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Wed, 13 Jul 2016 17:37:13 +0000
Message-ID: <12895.c232430112@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-232430112
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine/extremely happy with this. I'd mostly just want to see more docs on what's enabled by default, when to enable/disable certain things, and what common failures will look like. I think the usability thing will be the primary potential issue: if something breaks with hardening feature X and spits out an opaque compiler error (or worse, a runtime one), do we have a way to drive people towards the hardening documentation?
