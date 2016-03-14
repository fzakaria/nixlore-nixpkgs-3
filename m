From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: simplify packaging
Date: Mon, 14 Mar 2016 16:39:52 +0000
Message-ID: <13848.c196402963@nixpkgs.nixlore.dev>
In-Reply-To: <13848@nixpkgs.nixlore.dev>
References: <13848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13848#issuecomment-196402963
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, on closure-size branch the sizes (of `curl*.out`) are 22 MiB vs. 53MiB. There it seems reasonable to me to only have the big one, as much of the closure will be typically needed by something else anyway.
