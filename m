From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Sat, 04 Apr 2020 19:42:39 +0000
Message-ID: <84008.c609079503@nixpkgs.nixlore.dev>
In-Reply-To: <84008@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#issuecomment-609079503
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So if we'd move `notmuch-emacs-mua` to a separate `emacs` output and add some release notes explaining it now needs to be obtained from the `notmuch.emacs` output, this should be fine.

If you're splitting it, then the Emacs client itself should also be moved to that output to avoid confusion.
