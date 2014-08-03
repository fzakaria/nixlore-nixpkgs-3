From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Packaging PyCharm IDE
Date: Sun, 03 Aug 2014 19:08:22 +0000
Message-ID: <3198.c50999675@nixpkgs.nixlore.dev>
In-Reply-To: <3198@nixpkgs.nixlore.dev>
References: <3198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3198#issuecomment-50999675
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geerds: Better :-)  Some nitpick follows.
- Attribute names should (preferably) match package names. This means e.g. changing `pycharm_professional_313` to `pycharm-professional-313`. (This is the new attribute naming style.)
- Don't use the `.shortName` attribute of the license. Just using `licenses.asl20` is better.

Is it necessary to set `phases = ...`?
