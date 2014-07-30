From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Licenses: prefer spdx.org and improve docs
Date: Wed, 30 Jul 2014 18:37:29 +0000
Message-ID: <3408.c50660141@nixpkgs.nixlore.dev>
In-Reply-To: <3408@nixpkgs.nixlore.dev>
References: <3408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3408#issuecomment-50660141
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu: It's just alternate attribute name, so it's checked as before (that's the point).

IMHO it looks better to use directly `licenses."GPL-2.0+"`. I do agree that it's better to have just one (preferred) way. I didn't want to start converting all without prior discussion, so I put in this transitional patch that allows both. It's easy to merge without it if people don't like it.
