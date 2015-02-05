From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsigsegv tests fail with recent kernels
Date: Thu, 05 Feb 2015 15:49:12 +0000
Message-ID: <6028.c73068715@nixpkgs.nixlore.dev>
In-Reply-To: <6028@nixpkgs.nixlore.dev>
References: <6028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6028#issuecomment-73068715
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@olavks I think that is not a very good workaround, because even though you're disabling the tests, the library will still be broken.

I think a better workaround is that patch I linked to in the first comment. I've been using it since I posted this bug: the tests passed and I haven't noticed anything broken.
