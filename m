From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using Qt Creator: cannot find -lGL
Date: Thu, 01 Oct 2015 11:18:00 +0000
Message-ID: <9300.c144700151@nixpkgs.nixlore.dev>
In-Reply-To: <9300@nixpkgs.nixlore.dev>
References: <9300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9300#issuecomment-144700151
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Yes and no :-)

There was one commit before that that did the -L part, and later there was https://github.com/NixOS/nixpkgs/pull/10103 that fixed the -I part (I didn't see the issue with missing -I until later). Both fixes are included in master and release-15.09.
