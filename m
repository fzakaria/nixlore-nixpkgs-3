From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Mon, 20 Apr 2015 15:19:34 +0000
Message-ID: <7357.c94481867@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-94481867
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I never used a VPN plugin, but:
```
Apr 20 15:11:33 nixos gnome-session[13293]: Gjs-Message: JS LOG: Invalid VPN service type (cannot find authentication binary)
Apr 20 15:11:33 nixos NetworkManager[1136]: <error> [1429542693.165324] [vpn-manager/nm-vpn-connection.c:1899] get_secrets_cb(): Failed to request VPN secrets #2: (4) No agents were available for this request.
```
I've added some fake info to the VPN settings, but I guess that's not a wanted error.
