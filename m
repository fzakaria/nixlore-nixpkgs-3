From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Load ehci_hcd before ohci_hcd and uhci_hcd
Date: Sat, 05 Jul 2014 20:05:54 +0000
Message-ID: <3180.c48095274@nixpkgs.nixlore.dev>
In-Reply-To: <3180@nixpkgs.nixlore.dev>
References: <3180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3180#issuecomment-48095274
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to unstable + this branch, and indeed no warning appears. So I think it's ready to commit. (There were some other errors while booting but none looked obviously USB-related)
