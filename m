From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: disable default go module proxy
Date: Mon, 14 Oct 2019 12:18:17 +0000
Message-ID: <71049.c541643694@nixpkgs.nixlore.dev>
In-Reply-To: <71049@nixpkgs.nixlore.dev>
References: <71049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71049#issuecomment-541643694
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit, @c00w I've updated it to remove the /sumdb directory. 
I guess this change will change the modSha256 for all buildGoModule packages.
