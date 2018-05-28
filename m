From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove uses of builtins.toPath.
Date: Mon, 28 May 2018 12:46:20 +0000
Message-ID: <40937.c392517984@nixpkgs.nixlore.dev>
In-Reply-To: <40937@nixpkgs.nixlore.dev>
References: <40937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40937#issuecomment-392517984
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but we could stop using it, deprecate it with a warning, and possibly eventually replace it with an error saying "use --backwards-compat flag if you're trying to evaluate old code" or similar.
