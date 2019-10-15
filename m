From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: enable polkit_agent
Date: Tue, 15 Oct 2019 14:12:50 +0000
Message-ID: <71163.c542233263@nixpkgs.nixlore.dev>
In-Reply-To: <71163@nixpkgs.nixlore.dev>
References: <71163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71163#issuecomment-542233263
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That one does not stay in the runtime closure. Though, we do get it through ModemManager, which depends on libpolkit-gobject, so I retract my objection.
