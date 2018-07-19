From: "jlelse" <jlelse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically download virtualbox oracle extpack if allowUnfree = true
Date: Thu, 19 Jul 2018 06:54:10 +0000
Message-ID: <34796.c406173861@nixpkgs.nixlore.dev>
In-Reply-To: <34796@nixpkgs.nixlore.dev>
References: <34796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-406173861
X-GitHub-Login: jlelse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"I'm not sure what's the best way to fix that properly - a patch allowing to pass the extpack path as environment variable, and adding a wrapper package in front of virtualbox might help.
In case extpacks would change, we'd then only need to rebuild the wrapper, not whole virtualbox."

That sounds like a great idea, because this would allow one to manually download the extpack file from Oracle's page and install it, right?
