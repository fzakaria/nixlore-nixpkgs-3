From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add curlOpts to fetchurl
Date: Thu, 16 May 2013 08:26:50 +0000
Message-ID: <535.c17988031@nixpkgs.nixlore.dev>
In-Reply-To: <535@nixpkgs.nixlore.dev>
References: <535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535#issuecomment-17988031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would give the $curlOpts to the end of curl's argument list, so one can override even things that are already specified by default.
