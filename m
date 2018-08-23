From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerabilities in ghostscript and imagemagick
Date: Thu, 23 Aug 2018 11:28:04 +0000
Message-ID: <45458.c415382068@nixpkgs.nixlore.dev>
In-Reply-To: <45458@nixpkgs.nixlore.dev>
References: <45458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45458#issuecomment-415382068
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess one could try to find the first issue reported by the person in question, but that should be quite old — I don't think the 2016 story was the first part.

Upstream seems to patch specific holes pointed out to them, and the reporter says that the new ones are similar enough to the old ones to assume Ghostscript outside of external sandbox is dangerous until a significant refactoring of the code in question.
