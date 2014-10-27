From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ino/arduino-core fails to build binaries
Date: Mon, 27 Oct 2014 21:10:15 +0000
Message-ID: <4688.c60669808@nixpkgs.nixlore.dev>
In-Reply-To: <4688@nixpkgs.nixlore.dev>
References: <4688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4688#issuecomment-60669808
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, remember to clean the `.build` directory. I didn't know that ino cached stuff in .build, so I didn't understand why the build failed, even when I had patched the binaries!

Has arduino been broken since it was added in 2012!?
