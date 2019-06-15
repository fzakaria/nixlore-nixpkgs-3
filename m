From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 64-bit wine prefix creation fails to copy 32-bit libraries due to wrapper
Date: Sat, 15 Jun 2019 19:31:25 +0000
Message-ID: <63170.c502393468@nixpkgs.nixlore.dev>
In-Reply-To: <63170@nixpkgs.nixlore.dev>
References: <63170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63170#issuecomment-502393468
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an old patch for this that involves setting WINELOADER, I'll make a PR.
