From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: remove 99-main.network
Date: Thu, 24 Oct 2019 06:04:20 +0000
Message-ID: <71790.c545759655@nixpkgs.nixlore.dev>
In-Reply-To: <71790@nixpkgs.nixlore.dev>
References: <71790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71790#issuecomment-545759655
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another perk: NetworkManager can now configure resolved with the actual DNS servers, as the corresponding interfaces aren't managed anymore.
