From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Background command gets appended to custom Xsession with no option to disable it
Date: Fri, 15 Dec 2017 09:44:34 +0000
Message-ID: <32548.c351960882@nixpkgs.nixlore.dev>
In-Reply-To: <32548@nixpkgs.nixlore.dev>
References: <32548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32548#issuecomment-351960882
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are supposed to set `xserver.displayManager.sessionCommands` instead. At least that's what I'm currently doing to set a background.
Anyway we should add an option to change `.background-image` to something else.
