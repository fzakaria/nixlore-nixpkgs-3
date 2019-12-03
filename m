From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test: Use retry() in all looping functions that need timeouts
Date: Tue, 03 Dec 2019 16:49:20 +0000
Message-ID: <74898.c561255570@nixpkgs.nixlore.dev>
In-Reply-To: <74898@nixpkgs.nixlore.dev>
References: <74898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74898#issuecomment-561255570
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe using the decorator from https://pypi.org/project/retry/ or https://pypi.org/project/retrying/ would be nicer.

On the one hand: Yes. On the other hand: an extra dependency for such a little function seems like too much. What do you think?
