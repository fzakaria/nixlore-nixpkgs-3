From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: add support for `keybase://` protocol
Date: Mon, 09 Jul 2018 17:32:25 +0000
Message-ID: <43196.c403558245@nixpkgs.nixlore.dev>
In-Reply-To: <43196@nixpkgs.nixlore.dev>
References: <43196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43196#issuecomment-403558245
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetching from local worked, for those trying the same, you need to make sure the `url` attribute of `fetchgit` must be a path (aka no quotes, no `file://`).
