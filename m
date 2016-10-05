From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Wed, 05 Oct 2016 16:50:45 +0000
Message-ID: <17933.c251732094@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-251732094
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Good catch, thanks!

I updated the `scriptToList` so it catches newlines too, that should fix the problem you faced.

And thanks for the diff, this way indeed save some code, but might make the code harder to understand and to maintain on the long term.
