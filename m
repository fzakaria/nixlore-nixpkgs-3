From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant does not work with multiple interfaces
Date: Mon, 20 May 2019 08:59:52 +0000
Message-ID: <61391.c493899284@nixpkgs.nixlore.dev>
In-Reply-To: <61391@nixpkgs.nixlore.dev>
References: <61391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61391#issuecomment-493899284
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 we already have a module for separate configs per interface, its options are at `networking.supplicant`. For just `networking.wireless`, I think it's ok to just reuse the same config file for each interface.
