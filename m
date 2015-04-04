From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Useless warnings like File format not recognized
Date: Sat, 04 Apr 2015 20:00:39 +0000
Message-ID: <7166.c89652145@nixpkgs.nixlore.dev>
In-Reply-To: <7166@nixpkgs.nixlore.dev>
References: <7166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7166#issuecomment-89652145
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I am being ignorant here, but aren't .py files always text files and thus not strippable? If you consider that to be a hack, then I suppose there would be somewhat of an argument to just close this issue or to do what you said. 

Perhaps there are other tools which have a shorter run-time than strip which can be used to test for this; for example a command which extracts symbols and doesn't find any could be used to do do a test before strip runs. Similarly, the amount of times the tool gets called might be optimized, but I did not check that.
