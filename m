From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate replacing makeWrapper shell script with an executable
Date: Tue, 19 Jul 2016 18:25:02 +0000
Message-ID: <1263.c233722402@nixpkgs.nixlore.dev>
In-Reply-To: <1263@nixpkgs.nixlore.dev>
References: <1263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1263#issuecomment-233722402
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1. I don't think we should replace shell wrappers with C. We should make wrappers that match the language of the program they're wrapping (wrapper language == real prog language). I don't have any refs now, but there are problems with the current approach, and this is not solved by switching to C.
