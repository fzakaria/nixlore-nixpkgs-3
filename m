From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce with I3 doesn't display properly
Date: Wed, 16 Jun 2021 17:56:23 +0000
Message-ID: <43714.c862587803@nixpkgs.nixlore.dev>
In-Reply-To: <43714@nixpkgs.nixlore.dev>
References: <43714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43714#issuecomment-862587803
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know you probably moved on but here is how I did it, you can kill the desktop in the settings of xfce and tell xfce to never start or restart it.
Then you will only have the panel and i3

the noDesktop should only uninstall the desktop but currently it uninstalls also the panel which defeats the purpose in my opinion x)
