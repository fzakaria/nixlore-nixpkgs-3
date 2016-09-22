From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Thu, 22 Sep 2016 23:47:48 +0000
Message-ID: <18842.c249060410@nixpkgs.nixlore.dev>
In-Reply-To: <18842@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#issuecomment-249060410
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added wantedBy = multi-user.target, this is how another firewall package does it.
