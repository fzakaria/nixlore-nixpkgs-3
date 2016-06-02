From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pstoedit: depend on libwebp to fix linker failure
Date: Thu, 02 Jun 2016 11:36:53 +0000
Message-ID: <15888.c223266714@nixpkgs.nixlore.dev>
In-Reply-To: <15888@nixpkgs.nixlore.dev>
References: <15888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15888#issuecomment-223266714
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it would make sense to simply add this to `gd`'s propagated inputs; after the update, there a few packages that now have to be added to anything that uses `gd` ...
