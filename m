From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update postgresql
Date: Wed, 01 Jun 2016 05:32:04 +0000
Message-ID: <15863.c222896802@nixpkgs.nixlore.dev>
In-Reply-To: <15863@nixpkgs.nixlore.dev>
References: <15863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15863#issuecomment-222896802
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me.

I want to use the opportunity to ask a question, anybody here has opinions on the best way to fix #15512 

Postgis extension is broken after the multiple outputs patch. Regrouping everything under a single output would fix it, but it's probably not something we want to do? Should we create a new package that contains both postgres and any extensions (the way the NixOs module does)?
