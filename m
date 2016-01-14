From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos docs: show references to packages
Date: Thu, 14 Jan 2016 11:29:12 +0000
Message-ID: <12357.c171618117@nixpkgs.nixlore.dev>
In-Reply-To: <12357@nixpkgs.nixlore.dev>
References: <12357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12357#issuecomment-171618117
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkDefault` is generally used for config that defaults to a store path as that potentially changes often resulting in a rebuild of the manual.
