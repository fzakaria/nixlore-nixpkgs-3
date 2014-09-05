From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Linux kernel: enable CONFIG_CHECKPOINT_RESTORE
Date: Fri, 05 Sep 2014 09:19:04 +0000
Message-ID: <3545.c54602565@nixpkgs.nixlore.dev>
In-Reply-To: <3545@nixpkgs.nixlore.dev>
References: <3545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3545#issuecomment-54602565
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course it's always possible to manually switch all options that get
changed by CONFIG_EXPERT back to their defaults.

Problem is: these options might change from version to version, so it
would become somewhat of a maintenance burden to check/update.
