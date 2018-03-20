From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5.systemsettings can't load: kcm_splashscreen, kcm_desktoptheme, kcm_lookandfeel
Date: Tue, 20 Mar 2018 10:45:35 +0000
Message-ID: <27050.c374552387@nixpkgs.nixlore.dev>
In-Reply-To: <27050@nixpkgs.nixlore.dev>
References: <27050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27050#issuecomment-374552387
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cx405 In your NixOS 17.09 profile, is there anything in `/run/current-system/sw/lib/qt5`? It should be empty. If it is not empty, is there anything in `/run/current-system/sw/lib/qt-5.9`?
