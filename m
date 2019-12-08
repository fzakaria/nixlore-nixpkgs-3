From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-shell:init at 2015-05-23
Date: Sun, 08 Dec 2019 01:57:30 +0000
Message-ID: <73192.c562904621@nixpkgs.nixlore.dev>
In-Reply-To: <73192@nixpkgs.nixlore.dev>
References: <73192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73192#issuecomment-562904621
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-container is required at runtime, but is not in the dependencies nor propagated. And should it be limited to NixOS? or can someone run nixos-container on non-NixOS?
