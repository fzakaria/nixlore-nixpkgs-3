From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: prosody service - rename 'enabled' to 'enable'
Date: Mon, 30 Mar 2015 12:26:25 +0000
Message-ID: <7032.c87658973@nixpkgs.nixlore.dev>
In-Reply-To: <7032@nixpkgs.nixlore.dev>
References: <7032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7032#issuecomment-87658973
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do virtual hosts need an `enable[d]` option anyway? If you don't want a specific virtual host, just don't define it...
