From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 57: libjpeg-turbo-2.0.1: 1 advisory
Date: Fri, 11 Jan 2019 12:41:38 +0000
Message-ID: <52972.c453505071@nixpkgs.nixlore.dev>
In-Reply-To: <52972@nixpkgs.nixlore.dev>
References: <52972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52972#issuecomment-453505071
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the [recent Hydra failure](https://hydra.nixos.org/build/87096374) to build libjpeg-turbo was not caused by f603c1c52c585cd8835f6ec28d9b909064c3cd13. It is an issue of missing dependence between tests: https://github.com/libjpeg-turbo/libjpeg-turbo/pull/321
