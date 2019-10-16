From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Wed, 16 Oct 2019 17:10:38 +0000
Message-ID: <71095.c542800874@nixpkgs.nixlore.dev>
In-Reply-To: <71095@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#issuecomment-542800874
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What tests can we run, can we verify the closure sizes?

I'm also going to check on https://github.com/NixOS/nixpkgs/pull/27468#issuecomment-352144603, not sure what @fpletz meant by "dbus stuff". It could mean there's a particular service we need to enable. It's worth a check in a minimal environment anyway.
