From: "kolbycrouch" <kolbycrouch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rock64: kernel for Rock64 and RockPro64 systems
Date: Sun, 26 Apr 2020 17:29:52 +0000
Message-ID: <86007.c619590771@nixpkgs.nixlore.dev>
In-Reply-To: <86007@nixpkgs.nixlore.dev>
References: <86007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86007#issuecomment-619590771
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a 5.5 kernel on my github that works. I can also upload my nixpkgs tree for that board that includes an expression to build an Image.

it's hard for me to keep the kernel up to date with what's in master though, and it includes an overclock to 2.2/1.7 which may require fan cooling.

Although it's a fairly popular board, I think we can get into a mess if we start officially supporting lots of forked kernels of various versions for every come-and-go SBC out there.
