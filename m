From: "ralight" <ralight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libwebsockets 3.2.0 breaks Mosquitto
Date: Sun, 15 Sep 2019 21:55:14 +0000
Message-ID: <68588.c531602753@nixpkgs.nixlore.dev>
In-Reply-To: <68588@nixpkgs.nixlore.dev>
References: <68588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68588#issuecomment-531602753
X-GitHub-Login: ralight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mosquitto 1.6.5 does not fix this. There is a changelog entry which was written prior to this issue that is probably why you think it does have the fix. Sorry about that, I changed the changelog on the website post but not in the repo. The only fix for this is in libwebsockets itself.
