From: "pixelb" <pixelb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] coreutils: 9.12 -> 9.13
Date: Wed, 23 Dec 2026 22:43:18 +0000
Message-ID: <606672.c8011714384@nixpkgs.nixlore.dev>
In-Reply-To: <606672@nixpkgs.nixlore.dev>
References: <606672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606672#issuecomment-8011714384
X-GitHub-Login: pixelb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pixelb The fact that /etc/services is now required for running the tests might be something worth mentioning for other packagers with sandboxed environments. If not then sorry to have bothered you with that ;)

Hmm that is unexpected. Is this from gnulib's servent module? If so can you force non replacement by passing `gl_cv_func_getservbyport_works=yes` (if appropriate)
