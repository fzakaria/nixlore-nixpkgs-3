From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix references to gettext in bash scripts
Date: Wed, 17 Feb 2016 10:35:58 +0000
Message-ID: <13053.c185145861@nixpkgs.nixlore.dev>
In-Reply-To: <13053@nixpkgs.nixlore.dev>
References: <13053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13053#issuecomment-185145861
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oooops, this in turn exposes an issue with gettext.sh which doesn't wrap itself properly.
