From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add gitlab and gitlab-shell.
Date: Sat, 13 Dec 2014 14:59:06 +0000
Message-ID: <4796.c66878895@nixpkgs.nixlore.dev>
In-Reply-To: <4796@nixpkgs.nixlore.dev>
References: <4796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4796#issuecomment-66878895
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm that's annoying. First I hadn't noticed that we pulled in a binary dependency specific to linux, but there also isn't a 32bit build: https://rubygems.org/gems/libv8/versions

Maybe we can disable gitlab if system is i686?
