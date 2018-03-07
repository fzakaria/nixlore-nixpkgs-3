From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome-keyring: add option to enable the daemon as systemd service
Date: Wed, 07 Mar 2018 10:57:11 +0000
Message-ID: <36296.c371102146@nixpkgs.nixlore.dev>
In-Reply-To: <36296@nixpkgs.nixlore.dev>
References: <36296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36296#issuecomment-371102146
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closing as invalid. Thanks a lot to @jtojnar for your hint with the options to configure PAM accordingly, this makes it unnecessary to introduce another service as discussed in the IRC.

@Mic92 the test was intended to confirm the behavior of the new service I originally wanted to introduce. I'm unfortunately not sure how to check the integrity with gnome (I guess this requires a gnome-based test setup), so I'll close this for now and add a test in case I have sufficient time to.
