From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop (linux): 3.12.2916 -> 3.14.2921
Date: Mon, 16 Mar 2020 14:57:46 +0000
Message-ID: <82236.c599582880@nixpkgs.nixlore.dev>
In-Reply-To: <82236@nixpkgs.nixlore.dev>
References: <82236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82236#issuecomment-599582880
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, @turboMaCk, it could be your client asked for an update of the "Wire for Web" part of wire-desktop. That happens often and automatically afaict, if you quit and restart it's updated or if you click "update now."

P.s.: This is actually quite a severe wart I only found out about recently. In principle it allows them to update the encryption code you're running remotely. Which means they could turn it off completely whenever they want/are compelled through warrants or whatever. Seems like bad design for supposedly secure communication.
