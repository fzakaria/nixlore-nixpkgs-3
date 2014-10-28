From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ino/arduino-core fails to build binaries
Date: Tue, 28 Oct 2014 05:36:52 +0000
Message-ID: <4688.c60711985@nixpkgs.nixlore.dev>
In-Reply-To: <4688@nixpkgs.nixlore.dev>
References: <4688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4688#issuecomment-60711985
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brodul 
I had this trouble with missing avr-gcc too. Also, this was present before commit 5164872.

`nix-env -iA avrgcclibc` fixed the problem for me.

@bjornfor 
Last time I did a arduino checkout, repo the size was about 220MB.
