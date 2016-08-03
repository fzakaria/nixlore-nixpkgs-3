From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: use --disable-setuid-sandbox by default
Date: Wed, 03 Aug 2016 17:32:04 +0000
Message-ID: <17485.c237308304@nixpkgs.nixlore.dev>
In-Reply-To: <17485@nixpkgs.nixlore.dev>
References: <17485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17485#issuecomment-237308304
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz asked me to comment on this.  This change will merely anticipate a change to the default behavior from upstream anyways.  On desktop linux (i.e. not CrOS) they have stopped checking for the sandbox in the git master branch since June 11 (relevant bug here: https://bugs.chromium.org/p/chromium/issues/detail?id=598454).
