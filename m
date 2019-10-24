From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyder exec python processes which don't inherit the python path
Date: Thu, 24 Oct 2019 14:35:59 +0000
Message-ID: <70986.c545948480@nixpkgs.nixlore.dev>
In-Reply-To: <70986@nixpkgs.nixlore.dev>
References: <70986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70986#issuecomment-545948480
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that sounds like a reasonable thing. I've been checking a bit on the pyqt 5.13 restriction. Looks like it is a known works and not a known doesn't work thing. There is no next release yet with a lesser restriction, so I'm just going to remove this one and see if it works. I expect it will.
