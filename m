From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed user can't set timezone
Date: Sat, 08 Jun 2019 17:01:06 +0000
Message-ID: <55288.c500140886@nixpkgs.nixlore.dev>
In-Reply-To: <55288@nixpkgs.nixlore.dev>
References: <55288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55288#issuecomment-500140886
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It worked for me after a reboot. Maybe the polkit rules are not getting appliead during a `nixos-rebuild switch`?
