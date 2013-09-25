From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoc: add missing dependency on sourceHighlight/highlight/pygments
Date: Wed, 25 Sep 2013 19:27:47 +0000
Message-ID: <1003.c25117185@nixpkgs.nixlore.dev>
In-Reply-To: <1003@nixpkgs.nixlore.dev>
References: <1003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1003#issuecomment-25117185
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm leaning towards adding a enableStandardFeatures parameter that pulls in everything asciidoc might try to call in a default configuration. That means it'll pull in syntax highlighters, dblatex, graphviz etc. Those wishing to have a minimal asciidoc can set this parameter to false.
