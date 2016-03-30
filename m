From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hhvm: 3.6.0 -> 3.12.1
Date: Wed, 30 Mar 2016 18:30:43 +0000
Message-ID: <14151.c203569084@nixpkgs.nixlore.dev>
In-Reply-To: <14151@nixpkgs.nixlore.dev>
References: <14151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14151#issuecomment-203569084
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks very much like a parallel-make problem http://hydra.nixos.org/build/33846692/nixlog/1/tail Any idea how to work around it? Otherwise we should disable parallel building...
