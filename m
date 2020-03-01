From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rngd: fix clean shutdown
Date: Sun, 01 Mar 2020 02:51:14 +0000
Message-ID: <80920.c593045863@nixpkgs.nixlore.dev>
In-Reply-To: <80920@nixpkgs.nixlore.dev>
References: <80920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80920#issuecomment-593045863
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My system would get stuck while shutting down, waiting on rngd. This commit fixes that. Thank you :)
