From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Sun, 19 Jan 2020 07:07:55 +0000
Message-ID: <77734.c575974286@nixpkgs.nixlore.dev>
In-Reply-To: <77734@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#issuecomment-575974286
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abraunegg Thank you, clearly you've spent time worrying about stability. That `if else` check makes me want to use XDG_CONFIG_HOME but (and I forgot to update my original post) XDG_CONFIG_HOME isn't available in the systemd service. 

> Entirely headless => no XDG_CONFIG_HOME

Interesting.
