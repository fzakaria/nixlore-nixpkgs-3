From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontforge: CVE-2020-5395, CVE-2020-5496
Date: Sun, 24 May 2020 22:07:51 +0000
Message-ID: <88557.r417395789@nixpkgs.nixlore.dev>
In-Reply-To: <88557@nixpkgs.nixlore.dev>
References: <88557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88557#pullrequestreview-417395789
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't `nixpkgs-review` this giant rebuild on my laptop, sorry. But you could take the opportunity and replace `fetchurl` with `fetchFromGithub` and `http` with `https` in `meta.homepage`. :)
