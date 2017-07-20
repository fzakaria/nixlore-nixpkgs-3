From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: init at 3.4.9
Date: Thu, 20 Jul 2017 18:39:52 +0000
Message-ID: <27508.r51293710@nixpkgs.nixlore.dev>
In-Reply-To: <27508@nixpkgs.nixlore.dev>
References: <27508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27508#pullrequestreview-51293710
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If this is actually deterministic, that's great. It's still possible that a transitive dependency includes a range, but I'm quite happy to include this as is for now and then when we develop better tooling to handle our java projects, we can factor out more of this stuff.

Reviewed-by: copumpkin <copumpkin@users.noreply.github.com>
