From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of md5 support for fixed-output derivations
Date: Thu, 23 Feb 2017 21:21:56 +0000
Message-ID: <4491.c282125131@nixpkgs.nixlore.dev>
In-Reply-To: <4491@nixpkgs.nixlore.dev>
References: <4491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4491#issuecomment-282125131
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, actually when we sign git commits, we certify rather just the changes and not the whole history. (Noone's verifying signatures on ancestors AFAIK.)
