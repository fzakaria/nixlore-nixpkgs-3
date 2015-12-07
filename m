From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add simp_le, a simple non-interactive ACME client, with a NixOS service
Date: Mon, 07 Dec 2015 17:14:09 +0000
Message-ID: <11528.c162596696@nixpkgs.nixlore.dev>
In-Reply-To: <11528@nixpkgs.nixlore.dev>
References: <11528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11528#issuecomment-162596696
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Haha, nice. I've also opened a PR yesterday for this: #11506. But your code looks cleaner.

But I'm wondering why you chose to just use one state directory because this way only one certificate with all specified domains as SubjAltNames can be managed.
