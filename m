From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix systemd resolved nsswitch loading and clearly state NSS module's dependency on nscd
Date: Fri, 30 Jun 2017 00:43:01 +0000
Message-ID: <26967.c312144710@nixpkgs.nixlore.dev>
In-Reply-To: <26967@nixpkgs.nixlore.dev>
References: <26967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26967#issuecomment-312144710
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Assertions added! Should work that way. 😄

Now also includes a proposal commit to only add external stuff to nsswitch.conf when nscd is enabled.
