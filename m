From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: add possibility to fetch release assets
Date: Wed, 15 Apr 2020 11:02:59 +0000
Message-ID: <85289.c613971510@nixpkgs.nixlore.dev>
In-Reply-To: <85289@nixpkgs.nixlore.dev>
References: <85289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85289#issuecomment-613971510
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is probably not a good direction for fetchFromGitHub: it is not so complicated from the code level, but I think conceptually makes the behavior much more complicated. Instead, maybe a `fetchGitHubRelease` function?
