From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Zotero 5 standalone client
Date: Thu, 23 Nov 2017 10:25:01 +0000
Message-ID: <31479.c346580128@nixpkgs.nixlore.dev>
In-Reply-To: <31479@nixpkgs.nixlore.dev>
References: <31479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31479#issuecomment-346580128
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nico202 Can you try the following:
1. run `less $(which zotero)` and note the location of the `zotero-fhs-env` script location
2. run that script without any arguments to enter the chroot
3. start firefox from there manually (e.g. /run/current-system/bin/firefox or the path to your custom profile)
