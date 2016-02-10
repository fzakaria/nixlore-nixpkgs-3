From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd module: don't setup vconsoles if we are in a container
Date: Wed, 10 Feb 2016 10:31:22 +0000
Message-ID: <12909.c182301183@nixpkgs.nixlore.dev>
In-Reply-To: <12909@nixpkgs.nixlore.dev>
References: <12909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12909#issuecomment-182301183
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, why not put the whole `config` inside a `mkIf setVconsole`?
