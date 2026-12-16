From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: 2.14.3 -> 2.15.0, adopt
Date: Wed, 16 Dec 2026 02:06:28 +0000
Message-ID: <583279.c7756558521@nixpkgs.nixlore.dev>
In-Reply-To: <583279@nixpkgs.nixlore.dev>
References: <583279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583279#issuecomment-7756558521
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm going to backport this. we can hold off on merging to see if there's fallout from the current staging-next cycle, but we haven't noticed anything so far, and at least CVE-2026-50811 and CVE-2026-95512 were theoretically fixed by this version, so it seems prudent to backport. freetype is just also The Kind of Software With Vulnerabilities so this might make our lives easier in the future. feel free to close the backport pr if you disagree, though; we're not planning to review and merge immediately.
