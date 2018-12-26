From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Switch default linux package to the new LTS, 4.19
Date: Wed, 26 Dec 2018 04:51:10 +0000
Message-ID: <52863.c449903215@nixpkgs.nixlore.dev>
In-Reply-To: <52863@nixpkgs.nixlore.dev>
References: <52863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52863#issuecomment-449903215
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only downside of headers being older than the kernel is that applications may be configured without support for the latest kernel APIs. Since it takes time for applications to make use of new APIs and this use is made optional to support older kernels the updates to kernel headers are never urgent.
