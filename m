From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Sun, 20 Oct 2019 23:48:04 +0000
Message-ID: <71375.c544305237@nixpkgs.nixlore.dev>
In-Reply-To: <71375@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#issuecomment-544305237
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle Could you build with `{-K | --keep-failed}` and paste the relevant test log output? (If it's long, GitHub lets you surround it in a [``](https://developer.mozilla.org/en-US/docs/Web/HTML/Element/details) block (with empty one-line buffers between the HTML opening & closing tags and the contained Markdown fenced code blocks for the parser).) I'm guessing Valgrind isn't happy, and we never ran into this before?
