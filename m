From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: add an aarch64 channel
Date: Tue, 24 Nov 2020 13:11:48 +0000
Message-ID: <83049.c732964399@nixpkgs.nixlore.dev>
In-Reply-To: <83049@nixpkgs.nixlore.dev>
References: <83049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83049#issuecomment-732964399
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with the current Hydra state, I expect the stable branches should be usable &ndash; we do have [jobsets](https://hydra.nixos.org/jobset/nixos/release-20.09-aarch64) (and the corresponding binaries in cache), but we don't have channels, which may make it harder to choose "the right" commit.
