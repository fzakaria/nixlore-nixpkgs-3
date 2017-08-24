From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update packages: watchman, feh, whois, duc, evemu and debianutils
Date: Thu, 24 Aug 2017 19:03:14 +0000
Message-ID: <28548.c324727383@nixpkgs.nixlore.dev>
In-Reply-To: <28548@nixpkgs.nixlore.dev>
References: <28548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28548#issuecomment-324727383
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please put the "maintainers: add myself" commit first, else you break git bisect. (Use ```git rebase -i ${u} && git push -f```.)
