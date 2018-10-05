From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Fri, 05 Oct 2018 13:45:39 +0000
Message-ID: <37316.c427371241@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-427371241
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not coming from one of qutebrowser's scripts, it's coming from [tldextract](https://pypi.org/project/tldextract/) - see e.g. 
https://github.com/john-kurkowski/tldextract/issues/149. It's just a warning though.

From a quick look at its source, it seems to be possible to set `TLDEXTRACT_CACHE` in the environment to a different path.
