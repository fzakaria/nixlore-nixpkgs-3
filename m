From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simple EC2 user-data VM test
Date: Fri, 12 Jun 2015 03:23:03 +0000
Message-ID: <8013.c111341015@nixpkgs.nixlore.dev>
In-Reply-To: <8013@nixpkgs.nixlore.dev>
References: <8013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8013#issuecomment-111341015
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rbvermaa @edolstra should I add this test to the `tested` jobset? It seems desirable to keep the EC2 image working correctly when it's listed prominently (with a ton of different variations) on the homepage. It's a slightly expensive test (it builds an image) but it doesn't take all that long.
