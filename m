From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bepasty: Kind of modernize the module
Date: Wed, 29 May 2019 17:18:23 +0000
Message-ID: <61883.c497029485@nixpkgs.nixlore.dev>
In-Reply-To: <61883@nixpkgs.nixlore.dev>
References: <61883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61883#issuecomment-497029485
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ You might want to consider keeping the `dataDir` and `workDir` option around but adding a warning that the options are deprecated. This way existing installs could be automatically migrated. In a few NixOS releases the options could eventually be removed. If you do this then no one will lose any data, or have to do any migration work.
