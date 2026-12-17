From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add mkIntOption, mkStrOption, mkStrListOption
Date: Thu, 17 Dec 2026 17:46:00 +0000
Message-ID: <603819.c7815121363@nixpkgs.nixlore.dev>
In-Reply-To: <603819@nixpkgs.nixlore.dev>
References: <603819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603819#issuecomment-7815121363
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the parameters in the str case can be swapped without noticing, and adding a `readOnly = true;` attribute becomes a large edit instead of the small adjustment it should be. Similarly for checked int types, `defaultText`, etc.
Those are all good things to add, so they should be easy.
