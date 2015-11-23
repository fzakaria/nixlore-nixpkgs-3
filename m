From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdf-tools: init at v0.70
Date: Mon, 23 Nov 2015 14:41:39 +0000
Message-ID: <11220.c158955091@nixpkgs.nixlore.dev>
In-Reply-To: <11220@nixpkgs.nixlore.dev>
References: <11220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11220#issuecomment-158955091
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because `tablist` is defined to be a separate package (see
`tablist.el` source). You'll have to define another derivation for it
and then depend on it (see e.g. `magit` for an example).
