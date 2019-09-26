From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager fails to autoconnect on login
Date: Thu, 26 Sep 2019 01:53:51 +0000
Message-ID: <69368.c535295350@nixpkgs.nixlore.dev>
In-Reply-To: <69368@nixpkgs.nixlore.dev>
References: <69368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69368#issuecomment-535295350
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not using Gnome and can't confirm but seems Network Manager needs to start after gnome keyring.

I am not familiar with gnome keyring if is a service may need to be started 1st before network manager
