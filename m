From: "ooesili" <ooesili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libreswan: use /etc/ipsec.conf as config
Date: Mon, 08 Oct 2018 05:31:31 +0000
Message-ID: <48029.c427725275@nixpkgs.nixlore.dev>
In-Reply-To: <48029@nixpkgs.nixlore.dev>
References: <48029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48029#issuecomment-427725275
X-GitHub-Login: ooesili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. Changes to the config file no longer trigger restarts of the ipsec service because there is no longer a store path that changes. Not really sure how to get around this.
