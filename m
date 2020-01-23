From: "RX14" <RX14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.31.1 -> 0.32.1
Date: Thu, 23 Jan 2020 20:59:45 +0000
Message-ID: <75545.c577874479@nixpkgs.nixlore.dev>
In-Reply-To: <75545@nixpkgs.nixlore.dev>
References: <75545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75545#issuecomment-577874479
X-GitHub-Login: RX14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Definitely makes sense for when there's not such a tight dependency between versions, but not sure if that's now?

The last release will build the next release is the guarantee.

Bootstrapping crystal from the original ruby version is possible but takes hours (and is only possible on x86). Depends if your aim is to have maximum trust for everything, or whether your aim is to support building without a binary cache or what the tradeoff you want to make is.
