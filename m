From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build libinput to look for local quirks in /etc
Date: Sat, 26 Oct 2019 16:47:42 +0000
Message-ID: <70520.c546619760@nixpkgs.nixlore.dev>
In-Reply-To: <70520@nixpkgs.nixlore.dev>
References: <70520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70520#issuecomment-546619760
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joepie91 I don't think anyone said we didn't need this fix, in the end libinput needs to be configured to find configs from `/etc` if we wanted to support this in the module.
