From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: change alias from python2 to python3
Date: Thu, 19 Dec 2019 17:47:25 +0000
Message-ID: <76048.c567591997@nixpkgs.nixlore.dev>
In-Reply-To: <76048@nixpkgs.nixlore.dev>
References: <76048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76048#issuecomment-567591997
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the result of previous discussion on this topic was that it would be better to *remove* the `python` attribute, since switching it to point to `python3` would cause a lot of silent breakage.
