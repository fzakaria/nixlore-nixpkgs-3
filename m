From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell doesn't build because of gjs-internals dependency
Date: Tue, 29 Aug 2017 11:14:17 +0000
Message-ID: <28658.c325632418@nixpkgs.nixlore.dev>
In-Reply-To: <28658@nixpkgs.nixlore.dev>
References: <28658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28658#issuecomment-325632418
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I didn't think merges were able to do that. At least it should be discovered by people trying to pull, right?
It reminds me of a behavior, that I semi-regularly run into, during my rebases, where git would consider commits gone, hence drop them from my PR queue, without them actually having gone upstream...
