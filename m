From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Same Kernel installed again?
Date: Fri, 05 May 2017 11:35:34 +0000
Message-ID: <25513.c299442556@nixpkgs.nixlore.dev>
In-Reply-To: <25513@nixpkgs.nixlore.dev>
References: <25513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25513#issuecomment-299442556
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>So this seams to be a legitimate upgrade, but it's not really visible for a user what changed exactly.

Probably the inclusion of cgroups-v2 patch.

As for visibility — when some feature is added or a bug is fixed, we don't really care about visibility; for breaking changes — we at least try
