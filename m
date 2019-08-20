From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does runInLinuxVM really need "kvm" in systemFeatures?
Date: Tue, 20 Aug 2019 21:49:58 +0000
Message-ID: <67079.c523208930@nixpkgs.nixlore.dev>
In-Reply-To: <67079@nixpkgs.nixlore.dev>
References: <67079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67079#issuecomment-523208930
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It seems [1] that @edolstra added kvm as a requiredSystemFeature almost a decade ago. I wonder if anyone remembers why.

Well, if a builder set contains both KVM-capable and non-KVM-capable ones, the performance benefit of using the former is clear.
