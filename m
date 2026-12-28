From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 5.0.0 -> 5.0.1
Date: Mon, 28 Dec 2026 20:38:37 +0000
Message-ID: <606857.c8163599314@nixpkgs.nixlore.dev>
In-Reply-To: <606857@nixpkgs.nixlore.dev>
References: <606857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606857#issuecomment-8163599314
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DaGenix Good catch, I've updated this to fix the immediate issue with `ar` in the Lua build, however there is still the problem of the `tilemap` build helper. I have marked as broken for cross-compilation until I (or anyone else) can find a solution for this
