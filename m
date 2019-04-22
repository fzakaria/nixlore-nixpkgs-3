From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] kde_applications: 18.12.03 -> 19.04.1; kdeFrameworks: 5.56 -> 5.58; plasma-5: 5.15.3 -> 5.15.5
Date: Mon, 22 Apr 2019 21:43:54 +0000
Message-ID: <60035.c485563186@nixpkgs.nixlore.dev>
In-Reply-To: <60035@nixpkgs.nixlore.dev>
References: <60035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60035#issuecomment-485563186
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and as with the previous versions of kdenlive on NixOS there is missing codecs for rendering (only lossless is available)

Which codecs?

At runtime I also saw warnings for missing
* frei0r-plugins
* ffmpeg (probably runtime optional)
* ffplay
* ffprobe
