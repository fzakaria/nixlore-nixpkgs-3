From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos docs: show references to packages
Date: Wed, 03 Feb 2016 10:15:17 +0000
Message-ID: <12357.c179146147@nixpkgs.nixlore.dev>
In-Reply-To: <12357@nixpkgs.nixlore.dev>
References: <12357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12357#issuecomment-179146147
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem like a good idea because it makes manual evaluation depend on all those packages. That's the reason we were using `mkDefault` in the first place...

Also, doesn't this mean that users can no longer get a pre-built manual from the channel?
