From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable memory hotplug support
Date: Sat, 19 Jan 2019 23:57:35 +0000
Message-ID: <54095.c455825297@nixpkgs.nixlore.dev>
In-Reply-To: <54095@nixpkgs.nixlore.dev>
References: <54095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54095#issuecomment-455825297
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this broke the kernel on i686 unfortunately: https://hydra.nixos.org/build/87601303

> error: unused option: ACPI_HOTPLUG_MEMORY
