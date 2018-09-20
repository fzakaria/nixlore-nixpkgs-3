From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emby: ensure plugins are writeable
Date: Thu, 20 Sep 2018 11:07:00 +0000
Message-ID: <46959.c423143103@nixpkgs.nixlore.dev>
In-Reply-To: <46959@nixpkgs.nixlore.dev>
References: <46959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46959#issuecomment-423143103
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know why plugins are not writeable in the first place? Why does emby not set the permissions correctly itself? Does it copy files from the nix store?
