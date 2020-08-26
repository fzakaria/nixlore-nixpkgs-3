From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer 13 doesn't accept connections on NixOS on 18.09 with KDE Plasma/sddm while logged in
Date: Wed, 26 Aug 2020 18:32:49 +0000
Message-ID: <51320.c681051007@nixpkgs.nixlore.dev>
In-Reply-To: <51320@nixpkgs.nixlore.dev>
References: <51320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51320#issuecomment-681051007
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, for some reasons it seems to depend on which network I am, and it is not very deterministic. Yesterday I tried on a first network, and it took on average maybe 1mn to pick an ID (and another teamviewer on xubuntu 20.04 was also having troubles to get an ID). I tried today on another network and it gets an ID directly, so I guess in my case it is more an upstream issue. I however don't know why it was working directly when teamviewer was running inside a VM, maybe teamviewer was disturbed by my VPN...
