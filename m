From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No manpage for weechat
Date: Thu, 18 Apr 2019 07:00:59 +0000
Message-ID: <59300.c484380912@nixpkgs.nixlore.dev>
In-Reply-To: <59300@nixpkgs.nixlore.dev>
References: <59300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59300#issuecomment-484380912
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a good one. Currently, buildEnv links them in the same output out when using extraOutputsToInstall. I suppose that makes sense when installing an environment, but for wrappers not so much.

That's more or less what I did in the end :)

See #59487 for the patch.
