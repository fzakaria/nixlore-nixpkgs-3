From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restructure driver selection to be more architecture-neutral
Date: Wed, 22 Aug 2018 20:13:00 +0000
Message-ID: <45474.c415164016@nixpkgs.nixlore.dev>
In-Reply-To: <45474@nixpkgs.nixlore.dev>
References: <45474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45474#issuecomment-415164016
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. Maybe have the `else` case then just list all the drivers for the PCI(-E) cards.
