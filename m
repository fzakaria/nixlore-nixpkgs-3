From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-HTTP: add version 4000.2.13
Date: Fri, 02 May 2014 10:10:40 +0000
Message-ID: <2469.c42012984@nixpkgs.nixlore.dev>
In-Reply-To: <2469@nixpkgs.nixlore.dev>
References: <2469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2469#issuecomment-42012984
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You realize that this change won't have any effect because all compiler environments override the HTTP attribute with some other version that's specific to their Haskell Platform environment?
