From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus-sendto 3.8.6 fails to build on NixOS
Date: Sun, 07 Jan 2018 14:30:16 +0000
Message-ID: <33458.c355826510@nixpkgs.nixlore.dev>
In-Reply-To: <33458@nixpkgs.nixlore.dev>
References: <33458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33458#issuecomment-355826510
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Only d3ad52a58eb3e4513f962eb059918579d6813a39 is on staging, so I've gone ahead and reverted that, so we can tell if the gettext change was sufficient. :smile:
