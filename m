From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openssl should not have runtime dependency on perl
Date: Fri, 13 Mar 2015 01:01:54 +0000
Message-ID: <6763.c78726253@nixpkgs.nixlore.dev>
In-Reply-To: <6763@nixpkgs.nixlore.dev>
References: <6763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6763#issuecomment-78726253
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat In some conditions the current packaging has post_install to remove those scripts, but I'm not familiar enough with nixpkgs conventions to understand, what those conditions are (and why remote them only sometimes).
