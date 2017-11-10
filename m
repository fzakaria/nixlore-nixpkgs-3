From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Zotero 5 standalone client
Date: Fri, 10 Nov 2017 16:58:59 +0000
Message-ID: <31479.c343528301@nixpkgs.nixlore.dev>
In-Reply-To: <31479@nixpkgs.nixlore.dev>
References: <31479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31479#issuecomment-343528301
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm tagging you since no mantainer is explicitly set, and I saw you did some PR on this.

I used to be the maintainer for this package, but I haven't used Zotero in several years. 

As far as updating, it would be advisable to repackage the standalone client using `buildFHSUserEnv`.
