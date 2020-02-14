From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Fri, 14 Feb 2020 11:30:44 +0000
Message-ID: <75389.c586223492@nixpkgs.nixlore.dev>
In-Reply-To: <75389@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#issuecomment-586223492
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`slimlock` themes is working now, but there are still some issues. Try doing this:
1. boot your machine with slim enabled
1. enter your username and **wrong** password
1. enter your username and right password
1. observe crash without proper restart
