From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-control-center: Add mutter to dependencies
Date: Fri, 14 Jun 2019 17:09:49 +0000
Message-ID: <63124.c502190696@nixpkgs.nixlore.dev>
In-Reply-To: <63124@nixpkgs.nixlore.dev>
References: <63124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63124#issuecomment-502190696
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I don't understand what adding this to `buildInputs` is going to affect the wrapping when we already do
`XDG_DATA_DIRS : "${mutter}/share"`?

Edit: right gsettings schemas `${mutter}/share/gsettings-schemas/${mutter.name}/`
