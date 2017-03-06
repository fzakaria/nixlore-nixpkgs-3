From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gplates: use boost 160
Date: Mon, 06 Mar 2017 00:51:22 +0000
Message-ID: <23489.c284278393@nixpkgs.nixlore.dev>
In-Reply-To: <23489@nixpkgs.nixlore.dev>
References: <23489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23489#issuecomment-284278393
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for that. I just looked more carefully at hydra and apparently it was broken from the moment it was merged into nixpkgs. So I need to bisect between where it was merged in and where I based my fork. This will take a while, as I need to compile qwt6 too.
