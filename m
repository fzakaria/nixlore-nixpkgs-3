From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libagar: init at 1.5
Date: Mon, 05 Sep 2016 21:42:22 +0000
Message-ID: <18070.c244814200@nixpkgs.nixlore.dev>
In-Reply-To: <18070@nixpkgs.nixlore.dev>
References: <18070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18070#issuecomment-244814200
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~hold off merging please... docdev failing for some reason. trying without now.~~
~~Update: seems to work without the docdev. Seems something off with groff\man in master so I'm pushing the outputs commented out.~~
2nd update: nm. New _devdoc_ name. But there's an issue with "man -H" that needs fixing... unrelated and doesn't break though so I'm pushing it through.
