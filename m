From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll: linking to wrong version of python
Date: Fri, 08 Jan 2016 03:08:48 +0000
Message-ID: <12224.c169880483@nixpkgs.nixlore.dev>
In-Reply-To: <12224@nixpkgs.nixlore.dev>
References: <12224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12224#issuecomment-169880483
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://jekyllrb.com/docs/templates/ "Code snippet highlighting"

I'd guess you have pygments installed somewhere, pygments.rb detects it and uses the wrong Python version. Or something like that?

I'm looking into updating to jekyll 3, where rouge is the default.
