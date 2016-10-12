From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: unify builders for various versions
Date: Wed, 12 Oct 2016 13:31:01 +0000
Message-ID: <19484.c253213757@nixpkgs.nixlore.dev>
In-Reply-To: <19484@nixpkgs.nixlore.dev>
References: <19484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19484#issuecomment-253213757
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I put it in the commit message:

> "Well-maintained packages are expected to always build with the latest stable Vala version."
> 
> Maybe this means that my generic builder is then no longer necessary. Oh well...

The next step will be a mass replace and then see what breaks...
