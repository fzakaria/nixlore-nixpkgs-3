From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: Improve usage on macOS and Windows
Date: Fri, 06 Sep 2019 19:55:59 +0000
Message-ID: <67870.c528992978@nixpkgs.nixlore.dev>
In-Reply-To: <67870@nixpkgs.nixlore.dev>
References: <67870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67870#issuecomment-528992978
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macports has a patch for it here:

https://github.com/macports/macports-ports/blob/master/textproc/remind/files/patch-remove-apple-nag.patch

Might be better to just use that if it still applies.

Also make sure to update ```platforms``` to include macOS as well.
