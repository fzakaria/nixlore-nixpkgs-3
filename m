From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd: disable by default
Date: Fri, 09 Nov 2018 17:43:20 +0000
Message-ID: <50042.c437437999@nixpkgs.nixlore.dev>
In-Reply-To: <50042@nixpkgs.nixlore.dev>
References: <50042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50042#issuecomment-437437999
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, I figure this isn't a trivial merge and would appreciate if we could understand why it's been enabled by default up to now. Git archaeology has revealed that its existence goes way way back to 2007 (9963b263d3ac3ee2a4fa9fcc7efb9f97ad5d4b41) and it wasn't even possible to disable it until 2009 (3f6ca969671addd4e80a7c93c7cfc6434388a2b3).
cc @viric who introduced the enable option, @edolstra who introduced it in the first place.

Also cc @fpletz who gave me the idea that it might not actually be necessary.
