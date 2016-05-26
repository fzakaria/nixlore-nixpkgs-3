From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcef: init at 51.0.2704.47-1414
Date: Thu, 26 May 2016 23:13:42 +0000
Message-ID: <15648.c222020972@nixpkgs.nixlore.dev>
In-Reply-To: <15648@nixpkgs.nixlore.dev>
References: <15648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15648#issuecomment-222020972
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this -- moved `libcef` to a separate directory and built `chrome-sandbox` and resources. Should be good, although I haven't tested this with `nix-build` yet.
