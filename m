From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: support user-defined extra binds
Date: Tue, 10 Nov 2015 07:06:26 +0000
Message-ID: <7993.c155333459@nixpkgs.nixlore.dev>
In-Reply-To: <7993@nixpkgs.nixlore.dev>
References: <7993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7993#issuecomment-155333459
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any update on this?

> I think it's ok, except this systemd template system is preventing yet another useful feature: we cannot RequireMountsFor the extra binds :(

It seems that #3021 implements a unit per container, could that help with this problem?
