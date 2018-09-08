From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: make lightdm the default
Date: Sat, 08 Sep 2018 21:22:43 +0000
Message-ID: <30890.c419673686@nixpkgs.nixlore.dev>
In-Reply-To: <30890@nixpkgs.nixlore.dev>
References: <30890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30890#issuecomment-419673686
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I see, indeed, one does need to read the man. Fine, this might be better as the default interactive login, but I don't want this for `auto`. I made #46396 which reverts the `auto` part of this and the workarounds by @xeji that followed.
