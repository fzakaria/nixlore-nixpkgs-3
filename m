From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: prevent impure use of system Python
Date: Fri, 19 Jul 2019 21:16:13 +0000
Message-ID: <64262.c513380764@nixpkgs.nixlore.dev>
In-Reply-To: <64262@nixpkgs.nixlore.dev>
References: <64262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64262#issuecomment-513380764
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I’ve confirmed that the problem still occurs on an Ubuntu system with the latest master version of nixpkgs (663542ad0483131e8c36742283191a8f40a7363d), even if I build with sandboxing turned on.

I’ve reverted the CMake changes that were in this PR. Is there anything else that needs to be done for this?
