From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager.service not found
Date: Sun, 02 Dec 2018 12:14:16 +0000
Message-ID: <51375.c443503032@nixpkgs.nixlore.dev>
In-Reply-To: <51375@nixpkgs.nixlore.dev>
References: <51375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51375#issuecomment-443503032
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we make a patch to change `NetworkManager.service` to `network-manager.service` in
https://github.com/NetworkManager/NetworkManager/blob/master/data/NetworkManager-wait-online.service.in#L4 when installing networkmanager ?
