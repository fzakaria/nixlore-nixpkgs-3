From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Modularize the firewall and nixify the rules
Date: Tue, 22 Feb 2022 22:57:14 +0000
Message-ID: <23181.c1048290144@nixpkgs.nixlore.dev>
In-Reply-To: <23181@nixpkgs.nixlore.dev>
References: <23181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23181#issuecomment-1048290144
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/81172, `iptables` also just uses `nf_tables` under the hood.

Considering there hasn't been a reaction from the author on https://github.com/NixOS/nixpkgs/issues/23181#issuecomment-533144606 since 2019, I propose we close this.
