From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building gfortran fails on darwin
Date: Wed, 08 Apr 2015 21:14:38 +0000
Message-ID: <7261.c91039089@nixpkgs.nixlore.dev>
In-Reply-To: <7261@nixpkgs.nixlore.dev>
References: <7261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7261#issuecomment-91039089
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't remember specifics, but I doubt the solution relies on special PD features. Someone could probably port it over. If you decide to tackle this, please just carry over the exact patches from PD to minimize merge pain and whittle down the diff between PD and master!
