From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: build manpage in man output
Date: Thu, 17 Dec 2026 10:23:09 +0000
Message-ID: <589959.c7802829346@nixpkgs.nixlore.dev>
In-Reply-To: <589959@nixpkgs.nixlore.dev>
References: <589959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589959#issuecomment-7802829346
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason is that the generator script is built with the cross compiler but is immediately executed on the build host which is incorrect.
