From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set CONFIG_SHELL to stdenv.shell in the default builder, just like SHELL
Date: Thu, 17 Jul 2014 09:59:53 +0000
Message-ID: <2935.c49286883@nixpkgs.nixlore.dev>
In-Reply-To: <2935@nixpkgs.nixlore.dev>
References: <2935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2935#issuecomment-49286883
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for exporting CONFIG_SHELL. @7c6f434c, what's "risky" about it? I don't see how this could break anything.

This change seems like a good fit for the new 'staging' branch.
