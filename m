From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkspellmm: 3.0.4 -> 3.0.5
Date: Mon, 17 Sep 2018 18:18:43 +0000
Message-ID: <46790.c422118221@nixpkgs.nixlore.dev>
In-Reply-To: <46790@nixpkgs.nixlore.dev>
References: <46790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46790#issuecomment-422118221
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't checked because I remembered a package where adding file fixed it but in retrospect I might have patched the makefile as well. ofborg showed the message was still there so I reverted the "file" addition. Should be good now.
