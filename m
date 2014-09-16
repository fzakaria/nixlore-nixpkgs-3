From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: Cleanup in case reload fails
Date: Tue, 16 Sep 2014 22:35:13 +0000
Message-ID: <4114.c55824196@nixpkgs.nixlore.dev>
In-Reply-To: <4114@nixpkgs.nixlore.dev>
References: <4114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4114#issuecomment-55824196
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman It should be fine now. I tested failing the unit and it works fine to clean it up now. I'm going to go ahead and merge this so people don't get too startled upon firewall failure.
