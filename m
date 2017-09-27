From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluez doesn't build gatttool anymore
Date: Wed, 27 Sep 2017 20:59:02 +0000
Message-ID: <29542.c332653363@nixpkgs.nixlore.dev>
In-Reply-To: <29542@nixpkgs.nixlore.dev>
References: <29542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29542#issuecomment-332653363
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is added to `noinst_PROGRAMS` which seems to make it intentionally be left out.
