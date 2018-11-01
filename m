From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: KubeDNS -> CoreDNS
Date: Thu, 01 Nov 2018 00:03:32 +0000
Message-ID: <49516.c434888055@nixpkgs.nixlore.dev>
In-Reply-To: <49516@nixpkgs.nixlore.dev>
References: <49516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49516#issuecomment-434888055
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mhm. If they don't run well on ofborg there is a good chance they also break horrible in hydra that is even more contended at times. Any chance to increase some timeouts or so? This is not meant as blocker of this pull request, but would make our ci more reliable in future.
