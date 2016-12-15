From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document policy on `config` options
Date: Thu, 15 Dec 2016 21:38:28 +0000
Message-ID: <12596.c267451763@nixpkgs.nixlore.dev>
In-Reply-To: <12596@nixpkgs.nixlore.dev>
References: <12596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12596#issuecomment-267451763
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #16531 we basically came to the conclusion that the config should go into a `nixuser` layer.

I propose we do add documentation, in the vein of: “Using nixpkgs config to modify package behaviour is discouraged, explicit overrides of packages should be preferred. For user configuration a yet to be written `nixuser` layer would be used.”
