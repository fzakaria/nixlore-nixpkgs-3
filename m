From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud doesn't create the needed groups
Date: Mon, 12 Nov 2018 06:01:36 +0000
Message-ID: <48881.c437766287@nixpkgs.nixlore.dev>
In-Reply-To: <48881@nixpkgs.nixlore.dev>
References: <48881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48881#issuecomment-437766287
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli That solved it thanks. I've added a setting for it. Feel free to close it but I like the added coupling between the module and the firewall ports opening: https://github.com/NixOS/nixpkgs/pull/50256.
Btw I am so glad I switched to nixos. The ease of installation of programs as complex as nextcloud is spectacular (and I expect the maintenance a lot easier as well). This is the kind of selfhosted program I've always wanted to do but didn't want to commit the required time because of software complexity back on ubuntu.
