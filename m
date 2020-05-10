From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrangel broken
Date: Sun, 10 May 2020 19:35:27 +0000
Message-ID: <87511.c626378332@nixpkgs.nixlore.dev>
In-Reply-To: <87511@nixpkgs.nixlore.dev>
References: <87511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87511#issuecomment-626378332
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same error. I think some modern instruction is (for example sse4) is emitted and this is not available on all x86_64 systems.
