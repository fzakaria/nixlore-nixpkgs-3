From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-terminal: init
Date: Mon, 19 Aug 2019 22:39:15 +0000
Message-ID: <66990.c522780925@nixpkgs.nixlore.dev>
In-Reply-To: <66990@nixpkgs.nixlore.dev>
References: <66990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66990#issuecomment-522780925
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a lot of non-DE VTE-based terminals, is this needed for them?

Yes I believe that any terminal that wants https://github.com/NixOS/nixpkgs/issues/40878 feature (cwd in title and preserved across instances) needs this. Do we need documentation?
