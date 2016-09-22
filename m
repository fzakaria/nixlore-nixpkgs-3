From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix.optimise service
Date: Thu, 22 Sep 2016 03:28:24 +0000
Message-ID: <18378.c248801818@nixpkgs.nixlore.dev>
In-Reply-To: <18378@nixpkgs.nixlore.dev>
References: <18378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18378#issuecomment-248801818
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, slight correction ... `nix-daemon.nix` does have `extraOptions` where one could include `auto-optimise-store`.  Still, gonna keep that as a separate task, to get this thing merged.
