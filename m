From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos: robustness of device mounts
Date: Sun, 06 Mar 2016 08:54:31 +0000
Message-ID: <1858.c192839032@nixpkgs.nixlore.dev>
In-Reply-To: <1858@nixpkgs.nixlore.dev>
References: <1858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1858#issuecomment-192839032
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our hardware-configuration.nix gets mounts by UUID (maybe for a year already), so the probability of running into missing mounts is somewhat lessened. Otherwise the issue probably persists, judging from (my) lack of knowledge of any (other) steps that would address it.
