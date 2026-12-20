From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: fix restoring system clock from RTC
Date: Sun, 20 Dec 2026 07:57:14 +0000
Message-ID: <586701.c7882970994@nixpkgs.nixlore.dev>
In-Reply-To: <586701@nixpkgs.nixlore.dev>
References: <586701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586701#issuecomment-7882970994
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vifino I think it's better to add an option to set dumpdir here (with the default `/run/chrony`) so that someone can customise it if they want to.
