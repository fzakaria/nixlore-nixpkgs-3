From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird segfaults on NixOS
Date: Mon, 29 Jul 2019 19:12:36 +0000
Message-ID: <65563.c516124085@nixpkgs.nixlore.dev>
In-Reply-To: <65563@nixpkgs.nixlore.dev>
References: <65563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65563#issuecomment-516124085
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `xdg.portal.enable = true` fixes it. Thanks so much for this!

Do you think we should leave this issue open until 68 arrives, so others can see the workaround?
