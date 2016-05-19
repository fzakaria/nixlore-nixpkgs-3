From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus nixos module: add units for systemd user session
Date: Thu, 19 May 2016 05:27:48 +0000
Message-ID: <14396.c220230916@nixpkgs.nixlore.dev>
In-Reply-To: <14396@nixpkgs.nixlore.dev>
References: <14396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14396#issuecomment-220230916
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar and @joachifm, recap: This PR was reverted due to the xfce test failing.

With latest nixos-unstable (which has dbus 1.10.8) and this patch applied, the xfce tests no longer fail. Can we revisit reapplying it?
