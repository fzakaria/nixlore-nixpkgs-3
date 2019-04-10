From: "jhenahan" <jhenahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: get it to build again on darwin
Date: Wed, 10 Apr 2019 13:57:58 +0000
Message-ID: <59260.c481702211@nixpkgs.nixlore.dev>
In-Reply-To: <59260@nixpkgs.nixlore.dev>
References: <59260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59260#issuecomment-481702211
X-GitHub-Login: jhenahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an ugly patch in my personal config that lets the existing patch apply cleanly by stripping out the AIX logic that got added in 3.7.3.

https://gist.github.com/jhenahan/da79b184bbe8cfbc330d88a671f04848
