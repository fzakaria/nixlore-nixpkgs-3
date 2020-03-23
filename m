From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] openssl: 1.1.1d -> 1.1.1e
Date: Mon, 23 Mar 2020 08:14:03 +0000
Message-ID: <82793.c602446729@nixpkgs.nixlore.dev>
In-Reply-To: <82793@nixpkgs.nixlore.dev>
References: <82793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82793#issuecomment-602446729
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was tempted to suggest just patching the CVE like [in 19.09](https://github.com/NixOS/nixpkgs/commit/b2d71b411d), but the prospect of backporting all security fixes until next winter doesn't attract me.
