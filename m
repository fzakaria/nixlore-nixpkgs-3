From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network manager on KDE: can't configure network
Date: Fri, 01 Mar 2019 14:44:00 +0000
Message-ID: <56410.c468687544@nixpkgs.nixlore.dev>
In-Reply-To: <56410@nixpkgs.nixlore.dev>
References: <56410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56410#issuecomment-468687544
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also appears that typing

    kcmshell5 kcm_networkmanagement

opens the menu! So no idea what is doing the applet... Maybe they call "
kcm_networkmanagement.desktop" instead of "kcm_networkmanagement"?
