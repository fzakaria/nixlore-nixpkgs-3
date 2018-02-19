From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtmanager: 1.4.3 -> 1.5.0, cleanup dependencies
Date: Mon, 19 Feb 2018 09:59:31 +0000
Message-ID: <35151.c366640671@nixpkgs.nixlore.dev>
In-Reply-To: <35151@nixpkgs.nixlore.dev>
References: <35151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35151#issuecomment-366640671
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libvirt-glib dependency isn't new and explicitly required in virt-manager source. Don't think we can change that.
