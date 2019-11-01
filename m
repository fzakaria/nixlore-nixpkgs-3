From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] accountsservice: fix vendor extensions
Date: Fri, 01 Nov 2019 01:16:20 +0000
Message-ID: <72400.r310253773@nixpkgs.nixlore.dev>
In-Reply-To: <72400@nixpkgs.nixlore.dev>
References: <72400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72400#pullrequestreview-310253773
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. Personally, I would drop even the symlink check but since everything is a symlink in NixOS, it probably does not make sense.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
