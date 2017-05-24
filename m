From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have too many wine editions
Date: Wed, 24 May 2017 00:55:55 +0000
Message-ID: <26041.c303583527@nixpkgs.nixlore.dev>
In-Reply-To: <26041@nixpkgs.nixlore.dev>
References: <26041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26041#issuecomment-303583527
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea but let me rephrase the question then: what do we want to build on Hydra? `wineStaging` is useful for running games so it should probably be built in some configuration. There's also question of what feature sets do we want to build. Wine is a big beast so leaving users without prebuilt binaries is bad.

(But again, I can't be objective on that matter because I'm a `wineStaging` user :D)
