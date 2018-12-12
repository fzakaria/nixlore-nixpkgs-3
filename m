From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxappearance unable to save gtk2 settings
Date: Wed, 12 Dec 2018 01:55:13 +0000
Message-ID: <26909.c446432202@nixpkgs.nixlore.dev>
In-Reply-To: <26909@nixpkgs.nixlore.dev>
References: <26909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26909#issuecomment-446432202
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that the `lxappearance-gtk3` introduced by @romildo in https://github.com/NixOS/nixpkgs/pull/26496 actually solves this! It applies its settings to both gtk2 (`~/.gtkrc-2.0`) and gtk3 (`~/.config/gtk-3.0/settings.ini`) config files successfully.
