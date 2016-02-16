From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Tue, 16 Feb 2016 20:00:11 +0000
Message-ID: <11254.c184854982@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-184854982
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that `ibus-table-others` shouldn't have the `meta.isIbusEngine` attribute, since it's intended as a plugin to `ibus-table`, not `ibus` directly. The stuff I'm working on [here](https://github.com/laMudri/nixpkgs/tree/ibus-table-new) better reflects that, but still isn't working.

Given that those packages don't work anyway, there isn't really anything to test. Does `ibus-anthy` need to be tested, though?
