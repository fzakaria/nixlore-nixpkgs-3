From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim is not compiled with clipboard support
Date: Wed, 21 Jun 2017 11:02:08 +0000
Message-ID: <26726.c310044295@nixpkgs.nixlore.dev>
In-Reply-To: <26726@nixpkgs.nixlore.dev>
References: <26726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26726#issuecomment-310044295
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We/nixpkgs want to avoid unreproducible behavior such as detecting "what is present on the system" (whatever that means actually).  Another thing to avoid is trying to support too many versions/configurations. (more resources to build, more difficult to test, etc.)
