From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dconf: Allow creating custom databases
Date: Fri, 18 Jan 2019 11:53:26 +0000
Message-ID: <54150.c455521810@nixpkgs.nixlore.dev>
In-Reply-To: <54150@nixpkgs.nixlore.dev>
References: <54150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54150#issuecomment-455521810
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I like your second example

It does look cleaner, and perhaps optimal if we support strings and attrsets.

> albeit the presence of periods would mean having to quote the schema id

It looks like the keyfiles use the schema path, not id. Ie. `/`, though that still needs to be quoted.
