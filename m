From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xonsh 0.3.2 -> 0.3.4 and pygment
Date: Sun, 19 Jun 2016 23:03:25 +0000
Message-ID: <16350.c227025849@nixpkgs.nixlore.dev>
In-Reply-To: <16350@nixpkgs.nixlore.dev>
References: <16350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16350#issuecomment-227025849
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those tests seem to have already been broken before. UserDict isn't even on python3.

edit: it seems mycli doesn't run the tests on py3.4, but does on py3.5, but the tests assume py2.
