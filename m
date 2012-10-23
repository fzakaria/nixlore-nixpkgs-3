From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix waf env python to ${python}/bin/python
Date: Tue, 23 Oct 2012 18:19:19 +0000
Message-ID: <170.c9712211@nixpkgs.nixlore.dev>
In-Reply-To: <170@nixpkgs.nixlore.dev>
References: <170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170#issuecomment-9712211
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks nice. Another option would be to use substituteInPlace shell function [1, sec. 3.5] but this is safer (more precise).

[1] nixpkgs manual: http://hydra.nixos.org/build/3231043/download/2/manual/
