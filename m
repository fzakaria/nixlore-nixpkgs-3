From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 16.03 dropbear initrd not seeing keys
Date: Tue, 23 Aug 2016 10:03:37 +0000
Message-ID: <17927.c241685310@nixpkgs.nixlore.dev>
In-Reply-To: <17927@nixpkgs.nixlore.dev>
References: <17927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17927#issuecomment-241685310
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, you need the keys in store (because we need to pack them into initrd), so you need to use unquoted paths.

We need to check that the keys is really there in initrd, will do later..
