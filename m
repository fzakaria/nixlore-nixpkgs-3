From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: correct trusted_third_party_id_servers default
Date: Fri, 19 Apr 2019 11:07:17 +0000
Message-ID: <59880.c484854022@nixpkgs.nixlore.dev>
In-Reply-To: <59880@nixpkgs.nixlore.dev>
References: <59880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59880#issuecomment-484854022
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really like the idea of having servers phoning home and relying on those central 3pid servers by default.
We should perhaps list those values as examples instead of default ones, if we don't mind not matching the upstream default configuration.
