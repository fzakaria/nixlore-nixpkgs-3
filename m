From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 0.6.2b -> 1.1.3
Date: Mon, 01 Jul 2019 08:20:01 +0000
Message-ID: <63984.c507165726@nixpkgs.nixlore.dev>
In-Reply-To: <63984@nixpkgs.nixlore.dev>
References: <63984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63984#issuecomment-507165726
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I missed that we need to copy `Core.json` now so that that plugin is recognized. Users still need to get the Fundamental plugin from the store, but everything else works as normal.
