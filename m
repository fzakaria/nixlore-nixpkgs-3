From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 2.9.3 -> 3.0.2
Date: Tue, 12 Dec 2017 13:34:12 +0000
Message-ID: <31470.c351052509@nixpkgs.nixlore.dev>
In-Reply-To: <31470@nixpkgs.nixlore.dev>
References: <31470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31470#issuecomment-351052509
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, the problem is a runtime impurity, which can be "fixed" on non-NixOS by setting `QT_PLUGIN_PATH` and `LD_LIBRARY_PATH` appropriately. I've merged this in the interim. Thank you
