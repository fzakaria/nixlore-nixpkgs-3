From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: restart changed socket units
Date: Mon, 25 Nov 2019 13:22:07 +0000
Message-ID: <73871.c558152855@nixpkgs.nixlore.dev>
In-Reply-To: <73871@nixpkgs.nixlore.dev>
References: <73871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73871#issuecomment-558152855
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This question was more of a in-context heads-up. Of course doesn't need to stall this PR :-)

#71095 changed .socket files for the systemd user session, and I assume those were not properly reloaded/restarted, causing some already running gpg-agents not finding pinentry anymore.
