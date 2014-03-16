From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chromium: Add desktop entry.
Date: Sun, 16 Mar 2014 13:40:48 +0000
Message-ID: <1970.c37757326@nixpkgs.nixlore.dev>
In-Reply-To: <1970@nixpkgs.nixlore.dev>
References: <1970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1970#issuecomment-37757326
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may, I had no idea chromiumWrapper exists. I just put pkgs.chromium into systemPackages and assumed that the desktop entry is unimplemented because it wasn't installed.

So my pull should be abandoned. Instead I suggest fixing the naming to prevent any other such mishaps. I think 'chromium{,Beta,Dev}' should be the final wrapped version, and the current 'chromium{,Beta,Dev}' should be named differently.
