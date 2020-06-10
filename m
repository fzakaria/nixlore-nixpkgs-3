From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Files: can't show audio/video informations
Date: Wed, 10 Jun 2020 19:54:08 +0000
Message-ID: <53631.c642223337@nixpkgs.nixlore.dev>
In-Reply-To: <53631@nixpkgs.nixlore.dev>
References: <53631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53631#issuecomment-642223337
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, not really worried about GNOME, this would be more of a problem for people running some minimalistic WM.

The solution would be the same as for https://github.com/NixOS/nixpkgs/issues/89922, a second wrapper derivation. We might need that anyway since nautilus supports extensions and a wrapper would allow us to get rid of the global env var.
