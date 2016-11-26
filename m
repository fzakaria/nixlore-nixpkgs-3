From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: fix source file hash
Date: Sat, 26 Nov 2016 10:04:59 +0000
Message-ID: <20700.c263055030@nixpkgs.nixlore.dev>
In-Reply-To: <20700@nixpkgs.nixlore.dev>
References: <20700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20700#issuecomment-263055030
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we'll need some policy discussion about `staging-16.09`. Currently it's disabled on Hydra and I'm personally not really convinced of its usefulness (contrary to `staging`).

The worst outcome is when some people push mass-rebuild stuff through a separate branch and some don't, because it's complicated and it's more work for Hydra than either of the ways (when followed by everyone).
