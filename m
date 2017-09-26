From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image.nix: add top-level /version.txt file
Date: Tue, 26 Sep 2017 22:10:51 +0000
Message-ID: <29820.c332351123@nixpkgs.nixlore.dev>
In-Reply-To: <29820@nixpkgs.nixlore.dev>
References: <29820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29820#issuecomment-332351123
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds fine to me except it should probably use `config.system.nixosVersion` so it's consistent with what's in `isolinux.cfg`.
