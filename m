From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `disabledModules = [ "services/mail/rspamd.nix" ]` evaluation error
Date: Fri, 23 Feb 2018 02:21:01 +0000
Message-ID: <35286.c367889532@nixpkgs.nixlore.dev>
In-Reply-To: <35286@nixpkgs.nixlore.dev>
References: <35286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35286#issuecomment-367889532
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've a change coming up that removes the rmilter module because it's deprecated upstream. The same can be accomplished with rspamd proxy workers.

What are your changes to the rspamd module that you want to PR? We should get that into 18.03. ;)
