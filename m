From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoc: add missing dependency on sourceHighlight/highlight/pygments
Date: Thu, 26 Sep 2013 09:09:04 +0000
Message-ID: <1003.c25153244@nixpkgs.nixlore.dev>
In-Reply-To: <1003@nixpkgs.nixlore.dev>
References: <1003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1003#issuecomment-25153244
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I write an expression, I tend to enable every single available feature by default. If people worry about the size of the ascidoc expression, then it's always possible to override some of the build inputs with 'null' to cut down the size. Besides, I trust the size of the boost expression is going to go down, too, once we utilize the new "multiple outputs" feature to cut it down into smaller parts.
