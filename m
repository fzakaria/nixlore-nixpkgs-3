From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-configtool: patch paths to fcitx-remote
Date: Wed, 13 Nov 2019 01:21:11 +0000
Message-ID: <73272.c553193377@nixpkgs.nixlore.dev>
In-Reply-To: <73272@nixpkgs.nixlore.dev>
References: <73272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73272#issuecomment-553193377
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've opened an issue fcitx/fcitx-configtool#17 but the repo seems no longer maintained. Sad.

Thanks!  It is unfortunate that it is no longer maintained.

> I have another idea to replace only occurs of EXEC_PREFIX "/bin/fcitx-remote" (in gtk{3,}/config_widget.c) to have less surprise.

I think that would be the safer option.  If you can make this change I will merge in this PR.
