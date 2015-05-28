From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Updated OpenSSL to v1.0.2a
Date: Thu, 28 May 2015 21:58:05 +0000
Message-ID: <8050.c106612445@nixpkgs.nixlore.dev>
In-Reply-To: <8050@nixpkgs.nixlore.dev>
References: <8050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8050#issuecomment-106612445
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the latest fixes it seems that 0.9.8, 1.0.0, 1.0.1 and 1.0.2 branches are still getting security updates, so we could leave 1.0.1 as the default during the whole lifetime of the upcoming branch (it's better tested ATM, I expect). In that case we would add this as a separate package.

But maybe it's easier to try to have all at 1.0.2.
