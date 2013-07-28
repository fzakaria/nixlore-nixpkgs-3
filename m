From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to customize modules available to ipython?
Date: Sun, 28 Jul 2013 13:37:29 +0000
Message-ID: <64.c21683626@nixpkgs.nixlore.dev>
In-Reply-To: <64@nixpkgs.nixlore.dev>
References: <64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64#issuecomment-21683626
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have the opportunity to isolate packages from each other, something that no other distribution can afford. I submitted a pull request supporting python3 packages (which will be followed by pypyPackages). https://github.com/NixOS/nixpkgs/pull/786

Regarding "global" imports, we could add a nixos configuration value so that people can pollute global site-packages if they so desire.
