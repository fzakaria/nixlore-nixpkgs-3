From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-gandi: init at 0.0.1
Date: Thu, 04 Oct 2018 09:37:58 +0000
Message-ID: <47246.c426952106@nixpkgs.nixlore.dev>
In-Reply-To: <47246@nixpkgs.nixlore.dev>
References: <47246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47246#issuecomment-426952106
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @manveru, we recently refactored how plugins are being stored

see `pkgs/applications/networking/cluster/terraform-providers`. It now includes both official and unofficial plugins.
