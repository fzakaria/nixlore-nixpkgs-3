From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: fix merging options
Date: Wed, 06 Nov 2019 21:35:36 +0000
Message-ID: <72916.c550510852@nixpkgs.nixlore.dev>
In-Reply-To: <72916@nixpkgs.nixlore.dev>
References: <72916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72916#issuecomment-550510852
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aha! Yes, I've been having some problems and had to manually stop dhcpcd when using NetworkManager. But since that problem only appeared after the iwd changes were merged, I assumed the problem must lie somewhere else.
