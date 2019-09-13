From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tesseract does not compile anymore
Date: Fri, 13 Sep 2019 17:17:44 +0000
Message-ID: <68683.c531320391@nixpkgs.nixlore.dev>
In-Reply-To: <68683@nixpkgs.nixlore.dev>
References: <68683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68683#issuecomment-531320391
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora This is a `k2pdfopt` specific issue. As far as I know, `tesseract` used elsewhere in nixpkgs is working.  `k2pdfopt` seems to require a bunch of changes to its dependencies in a way that is hard to maintain.  I'll try to fix it this weekend.
