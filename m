From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gosmore: r30811 -> r31801, fix sha256
Date: Mon, 14 Dec 2015 08:50:47 +0000
Message-ID: <11524.c164380536@nixpkgs.nixlore.dev>
In-Reply-To: <11524@nixpkgs.nixlore.dev>
References: <11524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11524#issuecomment-164380536
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging. In the mean time there were another few commits to the svn external so this derivation broke again. :-/ I'll look at a way of fixing this more permanently (e.g. specifying the externals and their revisions explicitly).
