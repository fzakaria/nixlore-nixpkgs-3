From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: Simplify unit script names
Date: Fri, 17 Apr 2020 07:32:43 +0000
Message-ID: <85428.c615091833@nixpkgs.nixlore.dev>
In-Reply-To: <85428@nixpkgs.nixlore.dev>
References: <85428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85428#issuecomment-615091833
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just noticed that @lheckemann added this `unix-script` prefix in the same commit. Are we going to fight? 🤔
I suppose, I can concede either `unit-` or `script-`, but not both. (And to be honest, I still don’t see the need in either of those.)
