From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: init at git-2016-05-18
Date: Tue, 05 Apr 2016 20:21:39 +0000
Message-ID: <14479.c205975441@nixpkgs.nixlore.dev>
In-Reply-To: <14479@nixpkgs.nixlore.dev>
References: <14479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14479#issuecomment-205975441
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should add this in `all-packages.nix` inside the `linuxPackagesFor` function, e.g. where the NVIDIA drivers reside: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L10562
