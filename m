From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stripping in multiple-output derivations
Date: Mon, 13 May 2013 14:42:44 +0000
Message-ID: <529.c17816043@nixpkgs.nixlore.dev>
In-Reply-To: <529@nixpkgs.nixlore.dev>
References: <529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529#issuecomment-17816043
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: oh, yes! Silly me. I didn't realize that :-)

But stepping back a bit; it doesn't hurt to run strip on all files. It's just a bit annoying to see the error messages it produces for files it doesn't recognize. So maybe we can just redirect strip stderr to /dev/null?
