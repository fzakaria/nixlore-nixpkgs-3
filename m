From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: added switches for optional dependences
Date: Sat, 11 Mar 2017 01:37:51 +0000
Message-ID: <23730.c285829409@nixpkgs.nixlore.dev>
In-Reply-To: <23730@nixpkgs.nixlore.dev>
References: <23730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23730#issuecomment-285829409
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT** with your patch + `clementine.ipod = false;`, I can run clementine again, thanks!

Could you set the default for `clementine.ipod` to false? Since that's what's breaking the build, currently.
