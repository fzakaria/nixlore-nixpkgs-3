From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paprefs does not work
Date: Fri, 05 Oct 2018 23:41:11 +0000
Message-ID: <47947.c427526307@nixpkgs.nixlore.dev>
In-Reply-To: <47947@nixpkgs.nixlore.dev>
References: <47947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47947#issuecomment-427526307
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

paprefs 1.0 use GSettings module (with dconf backend). Also, since it [works in GNOME](https://github.com/NixOS/nixpkgs/issues/47938#issuecomment-427521801), and it only relies on the dconf service, there is no reason it should not work in Plasma.
