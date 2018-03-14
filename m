From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In 18.03 (beta), a terminal is spawn at startup with lightdm
Date: Wed, 14 Mar 2018 06:49:19 +0000
Message-ID: <36931.c372921585@nixpkgs.nixlore.dev>
In-Reply-To: <36931@nixpkgs.nixlore.dev>
References: <36931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36931#issuecomment-372921585
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR in fact I think my change was supposed to *prevent* this :P My change only affects the *first* login, making its default session whatever you've listed in `services.xserver.desktopManger.default` and `services.xserver.windowManager.default`.
