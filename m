From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: how to make a patch file with git
Date: Sat, 18 Nov 2017 03:51:54 +0000
Message-ID: <31778.c345416063@nixpkgs.nixlore.dev>
In-Reply-To: <31778@nixpkgs.nixlore.dev>
References: <31778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31778#issuecomment-345416063
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the instructions as-is are great, and the extra complexity of filterdiff isn't worth the benefits for this use case. Whereas, fetchpatch uses filterdiff to keep stable patch contents (shasum) when upstreams sometimes change bits of metadata (which are filtered.)
