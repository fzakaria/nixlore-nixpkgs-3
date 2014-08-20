From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail fails to run because it is not setuid root
Date: Wed, 20 Aug 2014 15:27:32 +0000
Message-ID: <3691.c52794810@nixpkgs.nixlore.dev>
In-Reply-To: <3691@nixpkgs.nixlore.dev>
References: <3691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3691#issuecomment-52794810
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, adding it to security.setuidPrograms should be simple enough (not much simpler and not much harder than enabling it in any other way)

I am not yet sure about the degree of security it provides, but it looks like it can be useful for protection against unnoticed accidental access to wrong places (looks nice enough to have)
