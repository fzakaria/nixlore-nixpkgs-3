From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added dependency to gnome-music. Can't start without gnome3.tracker
Date: Mon, 03 Aug 2015 08:23:49 +0000
Message-ID: <9087.c127162115@nixpkgs.nixlore.dev>
In-Reply-To: <9087@nixpkgs.nixlore.dev>
References: <9087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9087#issuecomment-127162115
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tracker` should be enabled if you not explicitly disabled it: `services.gnome3.tracker.enable = mkDefault true;`
