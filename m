From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevent Remove python dependency
Date: Sat, 23 Apr 2016 06:26:42 +0000
Message-ID: <8257.c213674713@nixpkgs.nixlore.dev>
In-Reply-To: <8257@nixpkgs.nixlore.dev>
References: <8257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8257#issuecomment-213674713
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some searching, and it looks like this script is only used during development of things depending on libevent. 

So I think it is safe to strip the shebangs out, move it to a lib folder and let any devs run it with python2 manually.

@KaiSforza can you do that?
