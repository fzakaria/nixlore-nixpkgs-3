From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mattermost service does not evaluate on NixOS-18.09
Date: Wed, 19 Aug 2020 01:07:51 +0000
Message-ID: <53835.c675793897@nixpkgs.nixlore.dev>
In-Reply-To: <53835@nixpkgs.nixlore.dev>
References: <53835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53835#issuecomment-675793897
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, but you can use `applyPatches` trivial builder to patch nixpkgs before using it. Or maintain a separate branch of nixpkgs for yourself.
