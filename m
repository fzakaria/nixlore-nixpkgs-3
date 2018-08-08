From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to show configs from `nested.clone` in the grub menu
Date: Wed, 08 Aug 2018 17:10:54 +0000
Message-ID: <44495.c411481747@nixpkgs.nixlore.dev>
In-Reply-To: <44495@nixpkgs.nixlore.dev>
References: <44495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44495#issuecomment-411481747
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anyone point out the last release with which `config.nested.clone` and `config.nested.children` worked?

This seems to be the last commit with an explicit mention on `nested.clone` and it removes support for this feature. :-(

https://github.com/NixOS/nixpkgs/commit/f07f221f0ee46e64bb8a51e04dec6bade8645cfa
