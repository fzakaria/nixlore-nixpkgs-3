From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: define defaut state dir (/var...) prefix
Date: Tue, 18 Feb 2014 16:25:59 +0000
Message-ID: <1773.c35401984@nixpkgs.nixlore.dev>
In-Reply-To: <1773@nixpkgs.nixlore.dev>
References: <1773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1773#issuecomment-35401984
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the use case for this? I mean, I can see why you want to override the state directory for a specific service (like PostgreSQL), but there already are options for that.
