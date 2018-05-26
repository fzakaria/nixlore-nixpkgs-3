From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staruml: unable to load old files, broken devtools, locale warnings
Date: Sat, 26 May 2018 16:46:16 +0000
Message-ID: <40585.c392273353@nixpkgs.nixlore.dev>
In-Reply-To: <40585@nixpkgs.nixlore.dev>
References: <40585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40585#issuecomment-392273353
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steveeJ Yeah as I mentioned earlier it's my own application, I guess you could see it as a pretty straightforward C application that embeds Luajit which includes an ffi implementation through which I dynamically load libsystemd. It does not fork multiple processes (unless actually using the fork syscall ofc).

Update: looking back I realize it may not have been very obvious that it is in fact a program I wrote myself (for which I built a custom nix package).
