From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] systemd: Add ability to define networks
Date: Fri, 21 Nov 2014 21:16:48 +0000
Message-ID: <5043.c64038945@nixpkgs.nixlore.dev>
In-Reply-To: <5043@nixpkgs.nixlore.dev>
References: <5043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5043#issuecomment-64038945
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker Yes, the current interface will remain almost exactly the same. One of the features not implemented at the moment are defaultGatewayWindowSize as networkd does not provide a window size option. The other is useHostResolvConf / openresolv integration with networkd.
