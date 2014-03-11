From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appending text to the version of package to indicate a variation
Date: Tue, 11 Mar 2014 14:49:27 +0000
Message-ID: <1756.c37303758@nixpkgs.nixlore.dev>
In-Reply-To: <1756@nixpkgs.nixlore.dev>
References: <1756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1756#issuecomment-37303758
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed the following unintended downgrades because of this change:

 `git-1.9.0-full` to `git-1.9.0`
 `firefox-27.0.1-with-plugins` to `firefox-27.0.1`
 `asciidoc-8.6.9-full` to `asciidoc-8.6.9`
 `ghostscript-9.06-with-X` to `ghostscript-9.06`
 `sqlite-3.8.0.2-interactive` to `sqlite-3.8.0.2`

There are probably more.
