From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: init at 0.2.6
Date: Wed, 14 Aug 2019 01:22:00 +0000
Message-ID: <66420.c521066727@nixpkgs.nixlore.dev>
In-Reply-To: <66420@nixpkgs.nixlore.dev>
References: <66420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66420#issuecomment-521066727
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> KeyError: 'DROPBOX_API_KEY'
> [1]    6765 abort      result-2/bin/maestral-gui

Yep, you need to set DROPBOX_API_KEY and DROPBOX_API_SECRET. It's mentioned in upstream's readme.
