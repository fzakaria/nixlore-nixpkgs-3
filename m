From: "antifob" <antifob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: custom config key types
Date: Thu, 24 May 2018 16:06:13 +0000
Message-ID: <40686.c391770381@nixpkgs.nixlore.dev>
In-Reply-To: <40686@nixpkgs.nixlore.dev>
References: <40686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40686#issuecomment-391770381
X-GitHub-Login: antifob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DSA keys have been deprecated upstream. Why does this commit defaults to re-supporting them?

edit: missed context. They should be disabled, though.
