From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nixos/systemd-boot: boot counting and automatic fallback
Date: Sun, 14 Jun 2020 12:44:12 +0000
Message-ID: <84204.c643761814@nixpkgs.nixlore.dev>
In-Reply-To: <84204@nixpkgs.nixlore.dev>
References: <84204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84204#issuecomment-643761814
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just [prepared the bump to `245.6`](https://github.com/NixOS/nixpkgs/pull/90333), which doesn't seem to include https://github.com/systemd/systemd/pull/15577 - do we need to wait for 9eaac58683788ae1870760ad61d594c8ce7a43a8 to have landed in our systemd package?

We also might need to address https://github.com/NixOS/nixpkgs/issues/86422#issuecomment-622272598, so actual sd-boot fixes manifest on existing installations.
