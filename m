From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rename gcc-wrapper to cc-wrapper and make compatible with clang
Date: Tue, 20 Jan 2015 03:22:29 +0000
Message-ID: <5676.c70598853@nixpkgs.nixlore.dev>
In-Reply-To: <5676@nixpkgs.nixlore.dev>
References: <5676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5676#issuecomment-70598853
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Ah, OK. I was planning to just merge to master once hydra finished, since (unlike something like a gcc upgrade) this change should ideally produce identical results to what we had working before. But if it's already in staging, great! I'll keep the jobset running to isolate issues due to this change, but I'll close this.
