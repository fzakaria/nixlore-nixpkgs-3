From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 6.9.4 -> 6.10.1 (security)
Date: Wed, 30 Mar 2016 08:01:05 +0000
Message-ID: <14313.c203308387@nixpkgs.nixlore.dev>
In-Reply-To: <14313@nixpkgs.nixlore.dev>
References: <14313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14313#issuecomment-203308387
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the changelog you linked, it seems like maintenance-style changes. Also, upstream recommends updating instead of backporting the security fixes:

> [...] I do encourge everyone to upgrade to dhcpcd-6.10.0 which has a lot of other fixes since those versions as well!
