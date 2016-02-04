From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.23.0 -> 0.26.0
Date: Thu, 04 Feb 2016 00:16:14 +0000
Message-ID: <12572.c179545885@nixpkgs.nixlore.dev>
In-Reply-To: <12572@nixpkgs.nixlore.dev>
References: <12572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12572#issuecomment-179545885
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this has defeated me for today. I couldn't get it to build however I suspect that there is a missing dependency that needs to be updated. I think that it is noticing that it is missing from the premade repo so maven tries to download it, ignoring our repo preference and trying to create it under `$HOME`. I suspect that getting the list of required packages should fix this but I haven't discovered a way to get that info.
