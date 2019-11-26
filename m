From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us broken on 19.09
Date: Tue, 26 Nov 2019 20:11:48 +0000
Message-ID: <74273.c558798159@nixpkgs.nixlore.dev>
In-Reply-To: <74273@nixpkgs.nixlore.dev>
References: <74273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74273#issuecomment-558798159
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe try https://github.com/NixOS/nixpkgs/pull/74289  @vaibhavsagar.
It looks like it maybe tried to load two different versions of qt plugins in the same process.
Shouldn't happen at all with qt wrappers that prefix `QT_PLUGIN_PATH`.
