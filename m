From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate: Use systemd timer instead of cron
Date: Tue, 16 Sep 2014 18:45:02 +0000
Message-ID: <2758.c55793048@nixpkgs.nixlore.dev>
In-Reply-To: <2758@nixpkgs.nixlore.dev>
References: <2758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2758#issuecomment-55793048
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding: this implementation would lose some versatility, so it should be changed (systemd itself reportedly allows enough versatility).
