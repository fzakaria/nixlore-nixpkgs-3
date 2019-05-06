From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Mon, 06 May 2019 11:16:53 +0000
Message-ID: <56430.c489585474@nixpkgs.nixlore.dev>
In-Reply-To: <56430@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#issuecomment-489585474
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Negative. Still get the same error. However, I'm still on NixOS 18.09, maybe something changed in 19.03?

Did you remove `/gnu/store` and `/lib/guix` and then rebuild NixOS?
Because otherwise it'll use the old version - see my comment about `rsync`.
Can you check which guix version you're using?
Previously guix showed the warning on all invocations of the command. Is that the case for you too?
