From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam module: enable pam_keyinit.so by default
Date: Mon, 30 Oct 2017 22:56:48 +0000
Message-ID: <30333.c340609559@nixpkgs.nixlore.dev>
In-Reply-To: <30333@nixpkgs.nixlore.dev>
References: <30333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30333#issuecomment-340609559
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're not in a great place as this is a regression in 17.09. When we get this approved I think we should keep it in master for at least 2 weeks before cherry-picking it in 17.09 to make sure there are no side-effect to the pam change. The saving grace is this probably affects very few people…
