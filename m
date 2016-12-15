From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: can not pair with steam controller
Date: Thu, 15 Dec 2016 23:42:05 +0000
Message-ID: <21159.c267477451@nixpkgs.nixlore.dev>
In-Reply-To: <21159@nixpkgs.nixlore.dev>
References: <21159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21159#issuecomment-267477451
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it, looks like something changed in steam so the udev rules need updating http://steamcommunity.com/app/353370/discussions/0/490123197956024380/

after fixing the udev rule, it works again
