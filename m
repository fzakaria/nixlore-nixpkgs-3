From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to fix "warning: not applying UID change ..." warnings
Date: Sun, 30 Oct 2016 10:12:30 +0000
Message-ID: <19599.c257142596@nixpkgs.nixlore.dev>
In-Reply-To: <19599@nixpkgs.nixlore.dev>
References: <19599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19599#issuecomment-257142596
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in most cases you don't need to care, really, e.g. simply delete `/var/lib/ntp` in this case (or maybe the UID change would go through without any changes).
