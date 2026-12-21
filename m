From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-web-unwrapped, element-desktop: 1.12.33 -> 1.12.38
Date: Mon, 21 Dec 2026 01:05:03 +0000
Message-ID: <592161.c7898257296@nixpkgs.nixlore.dev>
In-Reply-To: <592161@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#issuecomment-7898257296
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd leave
```
faketty pnpm run build --outputStyle=static
```
in line with what we use in element-desktop. 

I would like to merge this soon because of important security fixes. As I don't have an `aarch64-darwin` machine with nix setup, if more darwin fixes are necessary, I'd prefer to add them in follow-up PRs.
