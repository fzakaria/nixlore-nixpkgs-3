From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: load configuration files from global sysconfdir /etc
Date: Thu, 05 Jan 2017 09:32:55 +0000
Message-ID: <21648.c270601234@nixpkgs.nixlore.dev>
In-Reply-To: <21648@nixpkgs.nixlore.dev>
References: <21648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21648#issuecomment-270601234
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$(foo) is expanded late, by Make. It seems to be convention to use in case of Make flags in nixpkgs, just by looking at the number of matches in the package tree.

I wonder why the build fails, though, I can't reproduce it.
