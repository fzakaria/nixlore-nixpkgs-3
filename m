From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift service not working
Date: Wed, 30 Oct 2019 18:37:25 +0000
Message-ID: <72270.c548055380@nixpkgs.nixlore.dev>
In-Reply-To: <72270@nixpkgs.nixlore.dev>
References: <72270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72270#issuecomment-548055380
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the directory `/nix/store/g5gp928z33yl0mxhg5prgq0cp5ky2vgw-unit-redshift.service/` exists?
If it does not then I'd say it has been garbage-collected but your systemd configuration still points to that one.
