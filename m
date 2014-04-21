From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document changes since the 13.10 release
Date: Mon, 21 Apr 2014 13:50:19 +0000
Message-ID: <2112.c40936436@nixpkgs.nixlore.dev>
In-Reply-To: <2112@nixpkgs.nixlore.dev>
References: <2112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2112#issuecomment-40936436
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think I should include mesa 10.0.* -> 10.1.* bump?

(I thought we might, as Ubuntu 14.04 did the same, so we would be more compatible when having the same release number :) I haven't tested running yet, but Hydra rebuild looks good (x-updates, including a few minor updates), except for a mysterious libreOffice configure problem (no gtk-related changes in x-updates). http://hydra.nixos.org/build/10456399/nixlog/3/tail-reload
