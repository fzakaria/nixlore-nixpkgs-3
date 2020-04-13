From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split lego state directories causes account rate limits
Date: Mon, 13 Apr 2020 19:08:45 +0000
Message-ID: <85152.c613047121@nixpkgs.nixlore.dev>
In-Reply-To: <85152@nixpkgs.nixlore.dev>
References: <85152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85152#issuecomment-613047121
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man : merging every certificates in a single directory leads to this issue: https://github.com/NixOS/nixpkgs/issues/84409
It was considered blocking for 20.03 because it broke a behavior that was authorized and expected in simp_le’s age. (The idea of symlinking the account folder was proposed, but since noone reacted noone implemented it I guess)
