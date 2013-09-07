From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce suspend hibernate gone
Date: Sat, 07 Sep 2013 19:02:04 +0000
Message-ID: <940.c24007539@nixpkgs.nixlore.dev>
In-Reply-To: <940@nixpkgs.nixlore.dev>
References: <940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/940#issuecomment-24007539
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bingo! That's libusb1. Reverting to 1.0.9 helps. I'll send the request soon.
