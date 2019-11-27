From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosquitto service default config is insecure
Date: Wed, 27 Nov 2019 23:01:11 +0000
Message-ID: <27130.c559279115@nixpkgs.nixlore.dev>
In-Reply-To: <27130@nixpkgs.nixlore.dev>
References: <27130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27130#issuecomment-559279115
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch this last comment really saved my day -- and saved a deep dive into more detailed logs.
What I like most about Nixos is how its configs are short, to the point, and sane/secure by default making a working setup. I think we should update the service definition just a bit to make it workable by default. I just can't think up the best way here -- so that it worked for new configs and didn't make any unsafe surprises for the existing old configs.
