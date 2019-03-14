From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble building eclipse 3.5.2 in old nixpkgs from 2010 (aside: referencing "expired" binary caches)
Date: Thu, 14 Mar 2019 22:41:11 +0000
Message-ID: <57666.c473093438@nixpkgs.nixlore.dev>
In-Reply-To: <57666@nixpkgs.nixlore.dev>
References: <57666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57666#issuecomment-473093438
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since (sadly imo) nixpkgs only really accepts one version of a package at a time

This is not true. We are fine with multiple versions of single package, as long as there is good enough reason to keep the old one. Most of the time there is not any, so the concerns about maintenance costs of extra packages and security issues of ancient code prevail.
