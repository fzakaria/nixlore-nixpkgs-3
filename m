From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating, fixing and improving dmd
Date: Thu, 10 Aug 2017 06:12:18 +0000
Message-ID: <27743.c321460572@nixpkgs.nixlore.dev>
In-Reply-To: <27743@nixpkgs.nixlore.dev>
References: <27743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27743#issuecomment-321460572
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I consider this done and ready to be merged.
The CI build is failing on Darwin for the dub derivation which depends on dmd and fails because of #27889.
I tested on Darwin without that problem and everything is fine.
