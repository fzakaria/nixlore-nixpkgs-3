From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gspeech: init at 0.9.2
Date: Wed, 06 May 2020 06:10:36 +0000
Message-ID: <86641.c624460245@nixpkgs.nixlore.dev>
In-Reply-To: <86641@nixpkgs.nixlore.dev>
References: <86641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86641#issuecomment-624460245
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works fine: `nix run nixpkgs.picotts -c ./result/bin/gspeech-cli -i "hello world"`. @mothsART you know better how this package should be used: do you think it should be a self contained unit, or just the frontend?
