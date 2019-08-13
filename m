From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firmwareLinuxNonfree 2019-07-17 breaks iwlwifi
Date: Tue, 13 Aug 2019 18:33:05 +0000
Message-ID: <66575.c520954794@nixpkgs.nixlore.dev>
In-Reply-To: <66575@nixpkgs.nixlore.dev>
References: <66575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66575#issuecomment-520954794
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there are (or were) problems with `iwlwifi` beforehand [1]. Judging from that post I'm guessing `20190618` should be latest revision where everything should be working fine.

[1] https://bugs.archlinux.org/task/63117
