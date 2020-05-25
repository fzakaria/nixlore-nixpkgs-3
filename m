From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Navidrome
Date: Mon, 25 May 2020 22:53:25 +0000
Message-ID: <88903.c633736220@nixpkgs.nixlore.dev>
In-Reply-To: <88903@nixpkgs.nixlore.dev>
References: <88903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88903#issuecomment-633736220
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a fork of `nixpkgs` with a branch called `navidrome` that has this application: https://github.com/andrea96/nixpkgs/tree/navidrome

I also added myself to the mantainers.

Now I have ~two~ one question~s~:
- ~How can I correctly create a pull request?~
- My derivation doesn't compile the project but download the statically compiled binary (for x86_64). I tried to create a derivation which compile the program but I'm a noob...

PS: I also tried creating a service with systemctl and it works easily, if this package request will be satisfied I'll add the service too.
