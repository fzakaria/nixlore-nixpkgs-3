From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Tue, 24 Jul 2018 00:59:23 +0000
Message-ID: <44037.c407245882@nixpkgs.nixlore.dev>
In-Reply-To: <44037@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#issuecomment-407245882
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added a patch on top that fixes the initial connection setup from file (in case there's no other VPN connection already configured)
