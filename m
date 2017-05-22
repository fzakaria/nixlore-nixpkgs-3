From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Mon, 22 May 2017 07:14:56 +0000
Message-ID: <25610.c303018079@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#issuecomment-303018079
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Nope, as the default is now set to `%h/keybase` I just left that and didn't specify a mountpoint. When I look at this `'$HOME'` directory, it's only contents are: `.local/share/keybase` (with all the keybase files residing in that directory).
