From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] i686 support
Date: Wed, 01 Nov 2017 14:15:30 +0000
Message-ID: <31089.c341118262@nixpkgs.nixlore.dev>
In-Reply-To: <31089@nixpkgs.nixlore.dev>
References: <31089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31089#issuecomment-341118262
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, just the minimal ISOs have ~350 MB compressed, so there's something inside.

EDIT: my line of thought is that the main arguments to "kill i686" were Hydra build time and maintenance time, but we can provide i686 support almost to the extent of 17.03 *without* giving up those arguments.
