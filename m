From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcodeIntel: 20190312 -> 20190514
Date: Wed, 15 May 2019 08:53:30 +0000
Message-ID: <61518.c492567170@nixpkgs.nixlore.dev>
In-Reply-To: <61518@nixpkgs.nixlore.dev>
References: <61518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61518#issuecomment-492567170
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new microcode appears to work fine on my i7-2620M and i7-4790K (0x25 -> 0x27 even though Intel didn't bother to list it in [their microcode guidance](https://www.intel.com/content/dam/www/public/us/en/documents/corporate-information/SA00233-microcode-update-guidance_05132019.pdf).)
