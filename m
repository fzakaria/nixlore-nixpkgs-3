From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: add video and pdf preview options
Date: Sun, 06 Oct 2019 03:25:13 +0000
Message-ID: <70432.c538708330@nixpkgs.nixlore.dev>
In-Reply-To: <70432@nixpkgs.nixlore.dev>
References: <70432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70432#issuecomment-538708330
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't have to cover all the configurations items from the start. Just enable and maybe `preview= { image .... video ... pdf };` would be enough for a start. Looking at ranger
s manpage, seems like the configuration could be implemented as a plugin (this way no need to patch the default files).
