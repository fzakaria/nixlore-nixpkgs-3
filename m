From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx: fix failure to serve on aliases with regex captures
Date: Wed, 04 Dec 2019 16:12:07 +0000
Message-ID: <66532.c561715120@nixpkgs.nixlore.dev>
In-Reply-To: <66532@nixpkgs.nixlore.dev>
References: <66532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66532#issuecomment-561715120
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to see this get more attention/merged. Without it, my nginx config was unable to serve user directories (eg `example.com/~user/foo`) which caused some good head scratching for a while until I found the PR.
