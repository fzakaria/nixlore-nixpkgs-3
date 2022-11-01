From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `-fstack-clash-protection` hardening (and enable by default?)
Date: Tue, 01 Nov 2022 02:30:01 +0000
Message-ID: <53753.c1297937781@nixpkgs.nixlore.dev>
In-Reply-To: <53753@nixpkgs.nixlore.dev>
References: <53753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53753#issuecomment-1297937781
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you see otherspot than [this](https://github.com/NixOS/nixpkgs/blob/f7ecc5425cf4047066a4e9315ee15979156ad845/pkgs/build-support/cc-wrapper/add-hardening.sh#L47) that need to be updated ?

I would imagine there could be some fallout from adding the flag, i.e., it may break some packages, which would need to be fixed, updated or have the flag be removed from it.

Assuming my initial comment is still accurate as of today, then SUSE and Fedora have been using this flag for years already, so presumably the vast majority of packages should keep working fine.
