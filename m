From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 11 May 2017 03:51:59 +0000
Message-ID: <25610.c300675230@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#issuecomment-300675230
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, what do you mean I need a keybase service? These commits provide a kbfs service purely for running the Keybase Filesystem as a user service - for use with Keybase clients.

If you want to run the Keybase GUI app, the keybase service is also needed. I mistakenly thought ```kbfs``` also required that service but that doesn't seem to be the case. If you're not planning on adding it as part of this, no problem, I'll do it later.
