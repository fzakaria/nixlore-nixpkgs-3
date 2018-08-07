From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GVim built against GTK 3 can't find icons
Date: Tue, 07 Aug 2018 11:25:00 +0000
Message-ID: <44580.c411023837@nixpkgs.nixlore.dev>
In-Reply-To: <44580@nixpkgs.nixlore.dev>
References: <44580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44580#issuecomment-411023837
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just add something like `gnome3.adwaita-icon-theme` to `environment.systemPackages`. Desktop environments should do that for you.
