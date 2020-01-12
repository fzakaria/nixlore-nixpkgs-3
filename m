From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS Studio not providing full source in `include`
Date: Sun, 12 Jan 2020 14:51:26 +0000
Message-ID: <57627.c573422610@nixpkgs.nixlore.dev>
In-Reply-To: <57627@nixpkgs.nixlore.dev>
References: <57627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57627#issuecomment-573422610
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For it to work, libX11 has to be used as buildInput. This isn't a proper solution as the whole point of wlrobs is to not use X but wayland
