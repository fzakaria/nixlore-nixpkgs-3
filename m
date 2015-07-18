From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docbook2x tarball (dated March 2007) suddenly changes hash
Date: Sat, 18 Jul 2015 07:20:27 +0000
Message-ID: <8861.c122508020@nixpkgs.nixlore.dev>
In-Reply-To: <8861@nixpkgs.nixlore.dev>
References: <8861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8861#issuecomment-122508020
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sourceforge was/is down and while the site will display a 404 message, it doesn't return a 404 response, so curl is downloading the webpage causing the hash mismatch.
