From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.6.11.1 -> 3.6.12
Date: Sat, 08 Feb 2020 10:46:34 +0000
Message-ID: <79518.r355542135@nixpkgs.nixlore.dev>
In-Reply-To: <79518@nixpkgs.nixlore.dev>
References: <79518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79518#pullrequestreview-355542135
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On the whole I've only done very basic testing, but I think it's enough for this case.
Announcement: https://lists.gnupg.org/pipermail/gnutls-help/2020-February/004621.html

I tried this bump a few days ago because of Ed448 support ([for DNSSEC](https://gitlab.labs.nic.cz/knot/knot-dns/merge_requests/1105) in my case), but the way we build gnutls we'd need nettle >= 3.6 to get the feature and that's not released yet.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
