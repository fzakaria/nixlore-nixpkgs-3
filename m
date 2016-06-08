From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Set KillUserProcesses=no in logind.conf
Date: Wed, 08 Jun 2016 12:21:39 +0000
Message-ID: <16021.c224572472@nixpkgs.nixlore.dev>
In-Reply-To: <16021@nixpkgs.nixlore.dev>
References: <16021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16021#issuecomment-224572472
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of defaulting this to `no`. In my opinion, it's best to avoid changes which might surprise people. The old default of systemd worked fine for most people, and as far as I know, they changed it to work around some Gnome-Programs behaving badly. 

Aside from the upcoming discussion on what would be the default, can we make this a real configuration option so users can choose easily?
