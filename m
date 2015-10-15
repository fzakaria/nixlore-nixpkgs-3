From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fixed sbclBootstrap on darwin; added gtk-server and updated a few more packages
Date: Thu, 15 Oct 2015 10:16:19 +0000
Message-ID: <10229.c148343002@nixpkgs.nixlore.dev>
In-Reply-To: <10229@nixpkgs.nixlore.dev>
References: <10229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10229#issuecomment-148343002
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `sbclBootstrap` builds succeeds on darwin now, but the sbcl builds themselves do not (complaining about multiple cores), so the bootstrap seems still broken. http://hydra.nixos.org/build/26687500
