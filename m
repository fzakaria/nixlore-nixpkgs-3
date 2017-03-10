From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 0.9.1 -> 0.10.1
Date: Fri, 10 Mar 2017 20:30:54 +0000
Message-ID: <23724.c285776651@nixpkgs.nixlore.dev>
In-Reply-To: <23724@nixpkgs.nixlore.dev>
References: <23724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23724#issuecomment-285776651
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--backend webengine` works fine with this one, but the SSL error on Google domains is still present (https://github.com/qutebrowser/qutebrowser/issues/2319). I suspect the next place to look into is updating Qt?
