From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: investigate code containing buildEnv
Date: Mon, 30 May 2016 18:35:23 +0000
Message-ID: <14850.c222538910@nixpkgs.nixlore.dev>
In-Reply-To: <14850@nixpkgs.nixlore.dev>
References: <14850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14850#issuecomment-222538910
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The core of the issue is that default output(s) no longer contain everything, so the contents of `buildEnv` result was reduced and some use cases might miss something. It isn't really specific to `buildEnv`, as I see it...
