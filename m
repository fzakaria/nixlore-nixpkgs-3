From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plan9port: modify the builder to use the INSTALL script.
Date: Tue, 15 Apr 2014 08:35:57 +0000
Message-ID: <2266.c40457643@nixpkgs.nixlore.dev>
In-Reply-To: <2266@nixpkgs.nixlore.dev>
References: <2266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2266#issuecomment-40457643
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably doesn't make sense to display messages to end-users in the builder.sh script. Those who download the binary from Hydra never even run the script, and even those who do probably won't see the message. It's probably better to add that note to the NixOS wiki.
