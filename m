From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #7272 - re-Add modulesPath and add error context on module arguments evaluation.
Date: Mon, 18 May 2015 23:21:21 +0000
Message-ID: <7835.c103255580@nixpkgs.nixlore.dev>
In-Reply-To: <7835@nixpkgs.nixlore.dev>
References: <7835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7835#issuecomment-103255580
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp With your latest suggestion it seems to work fine now. Thanks!

So I guess that putting everything under `config` is needed only if you use `importsArgs`?
