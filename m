From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: 1.0.28 -> 1.0.29
Date: Tue, 11 Oct 2016 09:30:32 +0000
Message-ID: <19444.c252859687@nixpkgs.nixlore.dev>
In-Reply-To: <19444@nixpkgs.nixlore.dev>
References: <19444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19444#issuecomment-252859687
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is a summary of the changes:
> - Fix UDP communication with peers with link-local IPv6 addresses.
> - Ensure compatibility with OpenSSL 1.1.0.
> - Ensure autoreconf can be run without requiring autoconf-archive.
> - Log warnings about dropped packets only at debug level 5.
