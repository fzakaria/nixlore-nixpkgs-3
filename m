From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plex can't utilize hardware acceleration
Date: Sat, 20 Jan 2024 15:55:59 +0000
Message-ID: <64098.c1902145648@nixpkgs.nixlore.dev>
In-Reply-To: <64098@nixpkgs.nixlore.dev>
References: <64098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64098#issuecomment-1902145648
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. I believe hardware acceleration is present in the free version and the problem is due to the lack of VA-API drivers built with Plex libc.
