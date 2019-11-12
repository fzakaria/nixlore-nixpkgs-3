From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-configtool: patch paths to fcitx-remote
Date: Tue, 12 Nov 2019 16:08:13 +0000
Message-ID: <73272.c552961820@nixpkgs.nixlore.dev>
In-Reply-To: <73272@nixpkgs.nixlore.dev>
References: <73272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73272#issuecomment-552961820
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout 
The repo is [here](https://github.com/fcitx/fcitx-configtool). I've opened an issue https://github.com/fcitx/fcitx-configtool/issues/17 but the repo seems no longer maintained. Sad.

I have another idea to replace only occurs of `EXEC_PREFIX "/bin/fcitx-remote"` (in `gtk{3,}/config_widget.c`) to have less surprise.

What's your opinion?
