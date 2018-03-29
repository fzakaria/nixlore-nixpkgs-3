From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv3: pkg-config has a bogus path
Date: Thu, 29 Mar 2018 12:21:57 +0000
Message-ID: <35886.c377217966@nixpkgs.nixlore.dev>
In-Reply-To: <35886@nixpkgs.nixlore.dev>
References: <35886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35886#issuecomment-377217966
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. It may not be something that can be fully automated for all packages, but manually picking a header file to test per package, if the principle works, would at least prevent regressions like these.
