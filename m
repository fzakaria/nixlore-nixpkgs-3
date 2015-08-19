From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Add a better description to enable options.
Date: Wed, 19 Aug 2015 12:22:02 +0000
Message-ID: <9306.c132571630@nixpkgs.nixlore.dev>
In-Reply-To: <9306@nixpkgs.nixlore.dev>
References: <9306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9306#issuecomment-132571630
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to say that using `${pkg.meta.longDescription or pkg.meta.description}`
in a kind of `mkEnableOption` is a cool idea.
