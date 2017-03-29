From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-dymo: patch upstream for cups 2.2
Date: Wed, 29 Mar 2017 12:11:30 +0000
Message-ID: <24392.c290070593@nixpkgs.nixlore.dev>
In-Reply-To: <24392@nixpkgs.nixlore.dev>
References: <24392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24392#issuecomment-290070593
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat because it is only a couple of explicit includes it will not kill the build with old cups.
Apparently there are more printer drivers which stop building, e.g. hplip (hear-say in IRC) .
/cc @Mic92
