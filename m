From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 2.2.0 -> 2.3.0
Date: Fri, 27 May 2016 08:54:27 +0000
Message-ID: <15596.c222095297@nixpkgs.nixlore.dev>
In-Reply-To: <15596@nixpkgs.nixlore.dev>
References: <15596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15596#issuecomment-222095297
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on the tests. Most errors are caused by the assumption on executable presence and location. (Missing xxd & ul commands, /bin/echo not found, etc) and locale. I think I see the end of it. Hang tight :-).
