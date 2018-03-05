From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AArch64 for 18.03
Date: Mon, 05 Mar 2018 19:13:45 +0000
Message-ID: <33745.c370530001@nixpkgs.nixlore.dev>
In-Reply-To: <33745@nixpkgs.nixlore.dev>
References: <33745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33745#issuecomment-370530001
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for the stable stuff it might be easier to have (1), assuming that we _really_ want Zero Hydra Failures for aarch64 (i.e. explicitly disable on aarch64 whatever we don't fix).
