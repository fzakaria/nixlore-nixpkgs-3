From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stown: 1.2.1 -> 1.3.1
Date: Sun, 20 Dec 2026 21:06:21 +0000
Message-ID: <600998.c7894548560@nixpkgs.nixlore.dev>
In-Reply-To: <600998@nixpkgs.nixlore.dev>
References: <600998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600998#issuecomment-7894548560
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching this. Interestingly, nobody else has reported this bug. I guess "unlink" is rarely used (I certainly don't need it for my own use cases).
