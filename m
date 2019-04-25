From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge 1.1.3-1 goroutine abort on main start
Date: Thu, 25 Apr 2019 19:29:10 +0000
Message-ID: <60079.c486807252@nixpkgs.nixlore.dev>
In-Reply-To: <60079@nixpkgs.nixlore.dev>
References: <60079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60079#issuecomment-486807252
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that I came across this behavior (that a qt app crashed when locales are not set correctly)  in a previous project. Sadly, I can not remember whether we fixed it in the application by testing for locales or in the environment :disappointed: 

Do you still get an error if you set the locales?
```bash
LC_ALL=en_US.UTF-8 protonmail-bridge
```
or 
```bash
LANG=en_US.UTF-8 protonmail-bridge
```
