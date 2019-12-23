From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.20.8 -> 1.22.4, modemmanager: 1.10.6 -> 1.12.2
Date: Mon, 23 Dec 2019 14:03:22 +0000
Message-ID: <76205.c568483785@nixpkgs.nixlore.dev>
In-Reply-To: <76205@nixpkgs.nixlore.dev>
References: <76205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76205#issuecomment-568483785
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I think this is `internal` which is code in NetworkManager.
`dhcp` defaulted to `internal` since the update to `1.20`. However I'm already seeing bugreports and fixes because of using this code https://gitlab.freedesktop.org/NetworkManager/NetworkManager/merge_requests/368/diffs.
