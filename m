From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus service: use /etc/dbus-1 for configuration
Date: Wed, 01 Feb 2017 15:42:15 +0000
Message-ID: <22343.c276691290@nixpkgs.nixlore.dev>
In-Reply-To: <22343@nixpkgs.nixlore.dev>
References: <22343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22343#issuecomment-276691290
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this creates serious problems for Xfce users (disclosure: myself included but I have a custom nixpkgs branch anyway) I want to merge this sooner and postpone mass-rebuild changes (remove of `/run/current-system/sw/share` as the data path) for later. However let's wait for a bit -- maybe @layus / others want to express more opinions about both discussed approaches.
