From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Mon, 25 Feb 2019 15:47:39 +0000
Message-ID: <52464.c467062145@nixpkgs.nixlore.dev>
In-Reply-To: <52464@nixpkgs.nixlore.dev>
References: <52464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52464#issuecomment-467062145
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave using `string split0` and `string join0` another try after having previously failed a few times and managed to get it working. This module should now be able to handle any paths that don't include a newline, however it now requires fish 3 at minimum.
