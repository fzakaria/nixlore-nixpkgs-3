From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Tue, 10 Apr 2018 23:28:40 +0000
Message-ID: <35194.c380279110@nixpkgs.nixlore.dev>
In-Reply-To: <35194@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#issuecomment-380279110
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getconf is part of POSIX so it should work on Darwin. It's not packaged yet but we should be able to get it working in Darwin. Right now you should just rely on top-level "getconf" attribute though.

http://pubs.opengroup.org/onlinepubs/9699919799//utilities/getconf.html
