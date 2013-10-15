From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove manualNixMachines. Change target name if you want to maintain it ...
Date: Tue, 15 Oct 2013 22:36:03 +0000
Message-ID: <1059.c26378702@nixpkgs.nixlore.dev>
In-Reply-To: <1059@nixpkgs.nixlore.dev>
References: <1059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1059#issuecomment-26378702
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look at the description  "etc".target = "/etc/nix.machines.sample" is the new way achieving the same.
