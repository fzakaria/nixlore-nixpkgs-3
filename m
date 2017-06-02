From: "cynic" <cynic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add/resilio sync
Date: Fri, 02 Jun 2017 08:23:29 +0000
Message-ID: <26303.c305722905@nixpkgs.nixlore.dev>
In-Reply-To: <26303@nixpkgs.nixlore.dev>
References: <26303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26303#issuecomment-305722905
X-GitHub-Login: cynic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Have tested with `nixos-rebuild test -I nixpkgs=/home/cynic/nixpkgs --fast`, and seems to work fine on 17.03 with your changes.  I can't seem to make it possible to enable/disable per-user, but that's probably my lack of systemd knowledge showing; and it doesn't seem to be a big issue.  Thank you.
