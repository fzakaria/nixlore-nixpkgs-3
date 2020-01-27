From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Mon, 27 Jan 2020 21:37:33 +0000
Message-ID: <77578.c578965425@nixpkgs.nixlore.dev>
In-Reply-To: <77578@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#issuecomment-578965425
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Left a few comments. Could you have a look? apart from that this is still missing a NixOS VM test asserting that the DNS challenge works. I think it's important we test all aspects of this module as bugs can be a bit catastrophic. Do you need help with that?
