From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libreswan: use /etc/ipsec.conf as config
Date: Sat, 24 Oct 2020 11:15:05 +0000
Message-ID: <48029.c715900082@nixpkgs.nixlore.dev>
In-Reply-To: <48029@nixpkgs.nixlore.dev>
References: <48029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48029#issuecomment-715900082
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not the original submitter, but I can confirm that this issue is still relevant and that the proposed fix works. To my eyes, it is ready to merge.

There is still another stumbling block which could be fixed in the future: ipsec does not start if the directory `/etc/ipsec.d` does not exist.
