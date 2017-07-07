From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: Should statically link against jemalloc on OSX
Date: Fri, 07 Jul 2017 21:57:52 +0000
Message-ID: <27223.c313802884@nixpkgs.nixlore.dev>
In-Reply-To: <27223@nixpkgs.nixlore.dev>
References: <27223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27223#issuecomment-313802884
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamessan You claim that the semantics of that program is simple and that's exactly where you are wrong. It's not simple, because otherwise someone didn't take the time to write it and you wouldn't be asking me, right? 

I didn't give the advice for nothing. If you cannot prove that a particular program should work, what's there to discuss? Why even open an issue in the first place? 

I could tell you what's wrong in detail, but that would take quite some time to write down and even then I have my doubts whether or not you would recognize what I would say as correct; it would likely result in another round of questions.

It would also send the wrong message; that I will debug the problems that others create carelessly. I want programmers to think before they write down a program. If that's too much to ask, I'd rather have these programs full of bugs, such that users will flock to other programs with fewer or no problems.
