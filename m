From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove unnecessary uses of static ids
Date: Tue, 17 Mar 2015 16:38:53 +0000
Message-ID: <6843.c82460535@nixpkgs.nixlore.dev>
In-Reply-To: <6843@nixpkgs.nixlore.dev>
References: <6843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6843#issuecomment-82460535
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the name/uid mapping is forgotten when you run nixos-rebuild after removing it from the configuration. So there is a possibility that another user name might re-use the uid.
