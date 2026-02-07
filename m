From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Sat, 07 Feb 2026 04:15:24 +0000
Message-ID: <487497.c3863538929@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3863538929
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260207041524.5qOyLhZBzr3lItGperfie3vFnPbGGZoyRVVY5S45HHc@z>

It's possible we may have to enable the tokens in systemd to get this working. I was able to get a minimal compiled with cryptsetup that had one of the tokens, but no TPM or FIDO2, which is another part of the reason I went to the runpath solution.
