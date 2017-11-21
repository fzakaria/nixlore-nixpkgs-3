From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDL2 wayland support appears broken
Date: Tue, 21 Nov 2017 12:58:02 +0000
Message-ID: <31895.c346018836@nixpkgs.nixlore.dev>
In-Reply-To: <31895@nixpkgs.nixlore.dev>
References: <31895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31895#issuecomment-346018836
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be temporary fixed by https://github.com/NixOS/nixpkgs/commit/3772338be5b9ffbbc6b1b93bbd6ea052533a6180
Will see if it could be fixed in a better way. The error means that header is not yet generated from xml file at the stage it got requested.
