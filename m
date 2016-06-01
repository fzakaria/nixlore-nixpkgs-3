From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules.resolved: Enhance by upstream options
Date: Wed, 01 Jun 2016 15:29:20 +0000
Message-ID: <15897.c223030181@nixpkgs.nixlore.dev>
In-Reply-To: <15897@nixpkgs.nixlore.dev>
References: <15897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15897#issuecomment-223030181
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option  `services.resolved.dns` seems superfluous given that we have `networking.nameservers`.
