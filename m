From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.12.2 -> 1.14.4
Date: Sat, 22 Dec 2018 00:07:04 +0000
Message-ID: <51122.c449527562@nixpkgs.nixlore.dev>
In-Reply-To: <51122@nixpkgs.nixlore.dev>
References: <51122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51122#issuecomment-449527562
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the CVE, according to https://bugzilla.redhat.com/show_bug.cgi?id=1639067#c15, it only applies to internal DHCP implementation; we use dhclient instead.
