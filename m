From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lvm2: 2.03.01 -> 2.03.03
Date: Wed, 12 Jun 2019 04:40:36 +0000
Message-ID: <62942.c501117799@nixpkgs.nixlore.dev>
In-Reply-To: <62942@nixpkgs.nixlore.dev>
References: <62942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62942#issuecomment-501117799
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha, well I can't mark these as requested/required changes that need to be addressed, but improvements I've noticed after using this for a bit:

* [ ] `systemd-run` mention in one of the `udev` rules needs some working so that it works properly.  Hopefully this is staightforward to someone more familiar with these--and only a bit longer for anyone else.  Not sure if can be considered a "builtin" or... really what assumptions an be made.
* [ ] 2.03.04 has been released, so might as well bump to that while upgrading this! :)
