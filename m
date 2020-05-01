From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] emacs: improve setup hook
Date: Fri, 01 May 2020 22:34:30 +0000
Message-ID: <86491.c622595093@nixpkgs.nixlore.dev>
In-Reply-To: <86491@nixpkgs.nixlore.dev>
References: <86491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86491#issuecomment-622595093
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version in master causes EMACSLOADPATH variables like this: https://gist.github.com/Xe/5ab74c47227174908b50f6c60502e9e4#file-sh-cfg-L23

This patch seems to prevent that from happening for whatever reason.
