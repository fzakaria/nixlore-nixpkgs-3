From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: python2 -> python3
Date: Thu, 19 Dec 2019 03:39:21 +0000
Message-ID: <75910.c567317747@nixpkgs.nixlore.dev>
In-Reply-To: <75910@nixpkgs.nixlore.dev>
References: <75910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75910#issuecomment-567317747
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I tested a few binaries and got an import error `dbus.service`. I believe we're missing `dbus-python`. I first thought it was there but the `with python3Packages` had me fooled on the attr name.
