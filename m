From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] prometheus-*: fixes to deal with goPackages multiple-outputs changes
Date: Sun, 30 Aug 2015 05:10:56 +0000
Message-ID: <9539.c136085399@nixpkgs.nixlore.dev>
In-Reply-To: <9539@nixpkgs.nixlore.dev>
References: <9539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9539#issuecomment-136085399
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vim was being used during the build, believe it or not.  Something in embed-static.sh used xxd, which apparently comes from vim.
