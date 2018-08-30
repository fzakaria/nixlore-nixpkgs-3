From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable iwd support in networkmanager build
Date: Thu, 30 Aug 2018 07:48:57 +0000
Message-ID: <45762.c417223680@nixpkgs.nixlore.dev>
In-Reply-To: <45762@nixpkgs.nixlore.dev>
References: <45762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45762#issuecomment-417223680
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about this when working on the NM expressions but decided against it for now, since the iwd support is still marked as experimental.

Another thing to consider would be closure size – most people would probably still only use `wpa_supplicant`, do we want to add another dependency that does the same thing (not even completely) and will not ever be used?
