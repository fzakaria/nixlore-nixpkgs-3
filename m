From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add AppArmor PAM support
Date: Sat, 18 Apr 2015 20:48:53 +0000
Message-ID: <7344.c94199745@nixpkgs.nixlore.dev>
In-Reply-To: <7344@nixpkgs.nixlore.dev>
References: <7344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7344#issuecomment-94199745
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AppArmor is now enabled per service, as in `security.pam.services.su.enableAppArmor = true`, which does what you'd expect. Works for me. I believe it is ready to merge. It should make no difference for people who do not use it and should be safe to experiment with for those who care to do so. Also, the old code doesn't make sense, anyway.
