From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission service broke after 15.09 -> 16.03 upgrade
Date: Wed, 20 Jul 2016 08:49:34 +0000
Message-ID: <15361.c233890329@nixpkgs.nixlore.dev>
In-Reply-To: <15361@nixpkgs.nixlore.dev>
References: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361#issuecomment-233890329
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where is your "download-dir"?
Is it "far" from some system paths?
I set it into my home ;-)
Also, transmission daemon must be able to write it.
A made it :transmission and proper chmods.
It's all obvious things, but sometimes i may forget something...
