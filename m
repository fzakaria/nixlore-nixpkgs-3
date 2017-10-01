From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kore: init at 2.0.0
Date: Sun, 01 Oct 2017 18:46:49 +0000
Message-ID: <29989.c333397642@nixpkgs.nixlore.dev>
In-Reply-To: <29989@nixpkgs.nixlore.dev>
References: <29989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29989#issuecomment-333397642
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please review my changes in https://github.com/NixOS/nixpkgs/pull/29989/commits/717e6ac0c55afb075e718a0ec01aedc5a2158420

The patch is needed because without it `path/to/kore run` will fail when `kore` is not in `PATH`.
