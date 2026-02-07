From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Sat, 07 Feb 2026 04:07:21 +0000
Message-ID: <487497.c3863526444@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3863526444
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260207040721.PT7p0pHBRwpMTCUoMlkE9ib8N8qRsP-HBNjCuT9re6E@z>

> We've come full circle back to the original solution. Perhaps I shouldn't have accepted this potentially contentious resolution.

I meant actually copying the necessary libraries from a minimal systemd bootstrapped with a smaller cryptsetup into a larger cryptsetup. At present, this still adds a dependency on all of systemd (not the minimal version) to cryptsetup.
