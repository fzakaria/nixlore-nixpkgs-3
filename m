From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsdist: init
Date: Sun, 10 Jun 2018 07:25:04 +0000
Message-ID: <39767.c396027441@nixpkgs.nixlore.dev>
In-Reply-To: <39767@nixpkgs.nixlore.dev>
References: <39767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39767#issuecomment-396027441
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to change ```CapabilityBoundingSet``` to ```AmbientCapabilities``` and it should work.
