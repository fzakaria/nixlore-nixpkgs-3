From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim is not compiled with clipboard support
Date: Mon, 26 Jun 2017 07:07:22 +0000
Message-ID: <26726.c310979911@nixpkgs.nixlore.dev>
In-Reply-To: <26726@nixpkgs.nixlore.dev>
References: <26726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26726#issuecomment-310979911
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's a matter of policy, I guess.  Maybe we should agree on some nixpkgs-wide guideline describing how much heavy/light the default versions are expected to be for non-mass-rebuild packages and how we call the other variants (minimal, full, light, etc.);  there might be exceptions in some specific cases, but it would seem nice to aim for some level of consistency.
