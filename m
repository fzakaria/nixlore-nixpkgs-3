From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhd: 3.10.2.0 -> 3.10.3.0
Date: Fri, 02 Feb 2018 19:07:30 +0000
Message-ID: <34434.c362676647@nixpkgs.nixlore.dev>
In-Reply-To: <34434@nixpkgs.nixlore.dev>
References: <34434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34434#issuecomment-362676647
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome!

I got emailed about 9c6a17c5243d785c345a681ada4f0a4e9227953d since you referenced it in your issue. I need to test this weekend but pinning the boost version may cause gnuradio building to fail as it uses latest boost. If so this pr may want to revert that commit?
