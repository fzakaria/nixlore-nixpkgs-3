From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium.enableWideVine does not build
Date: Thu, 27 Jul 2017 18:40:46 +0000
Message-ID: <26299.c318450515@nixpkgs.nixlore.dev>
In-Reply-To: <26299@nixpkgs.nixlore.dev>
References: <26299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26299#issuecomment-318450515
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moretea I tried your patch, and it solved the problem for Spotify at least, which also wants widevine.

That being said, the build time on Chromium is unholy...

For others who might experience this problem too, Google Chrome has WideVine built in and works fine on NixOS as of now.
