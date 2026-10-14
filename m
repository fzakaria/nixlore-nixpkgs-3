From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Wed, 14 Oct 2026 17:50:25 +0000
Message-ID: <573943.rc4274303291@nixpkgs.nixlore.dev>
In-Reply-To: <573943.patch.a9966de55a05@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev> <573943.patch.a9966de55a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#discussion_r4274303291
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014175025.udpnVCOihTgWsqu-Ire4Xne_ZCb_3N0mS-yL7fWEoKQ@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -91,6 +98,11 @@ in
>            {file}`«pkg»/etc/dbus-1/session.d`
>            {file}`«pkg»/share/dbus-1/session.d`
>            {file}`«pkg»/share/dbus-1/services`

I think we should remove this.
