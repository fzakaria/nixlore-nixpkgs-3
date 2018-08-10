From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Fri, 10 Aug 2018 10:34:52 +0000
Message-ID: <42838.c412045163@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-412045163
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kconfig language/mechanism is actually quite popular in the embedded community, for instance Buildroot, BusyBox, Crosstool-ng, OpenWRT, U-Boot all use it. Nothing of those that's currently packaged needs to care about the config file to the same precision as our kernel package does, however.
