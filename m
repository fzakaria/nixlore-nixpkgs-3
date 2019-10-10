From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: 2.3.7.2 -> 2.3.8
Date: Thu, 10 Oct 2019 14:11:34 +0000
Message-ID: <70862.r300098528@nixpkgs.nixlore.dev>
In-Reply-To: <70862@nixpkgs.nixlore.dev>
References: <70862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70862#pullrequestreview-300098528
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think we should backport, i.e. due to fixes like:

> - v2.3.7 regression: If a folder only receives new mails without any
> other mail access, dovecot.index.log keeps growing forever and
> dovecot.index keeps being rewritten for every mail delivery.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
