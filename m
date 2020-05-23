From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Sat, 23 May 2020 18:49:11 +0000
Message-ID: <76542.c633116131@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-633116131
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can't know all "public IP adresses" at configuration time anyways, as they can also be provided dynamically via DHCP or router advertisements.

@flokli agreed, this was only about potential regressions, I didn't intend to implement something for this use case.

I've also documented this change in the changelog and squashed the commits. From my point of view this should be ready now.
