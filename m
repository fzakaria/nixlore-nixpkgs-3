From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tomcat: add purifyOnStart option
Date: Wed, 01 Aug 2018 14:41:19 +0000
Message-ID: <44303.c409599125@nixpkgs.nixlore.dev>
In-Reply-To: <44303@nixpkgs.nixlore.dev>
References: <44303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44303#issuecomment-409599125
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version specifically keeps logs in place. Not sure if `find` is the best way to do it (with all the options), but it works fine.
