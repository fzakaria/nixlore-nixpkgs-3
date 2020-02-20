From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 2.7 -> 2.7.1
Date: Thu, 20 Feb 2020 22:25:57 +0000
Message-ID: <80672.r362279328@nixpkgs.nixlore.dev>
In-Reply-To: <80672@nixpkgs.nixlore.dev>
References: <80672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80672#pullrequestreview-362279328
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested. All fine for me.

Security fixes should be backported to `release-19.09`:

- https://github.com/weechat/weechat/commit/6f4f147d8e86adf9ad34a8ffd7e7f1f23a7e74da (CVE-2020-8955)
- https://github.com/weechat/weechat/commit/9904cb6d2eb40f679d8ff6557c22d53a3e3dc75a
- https://github.com/weechat/weechat/commit/40ccacb4330a64802b1f1e28ed9a6b6d3ca9197f

See https://weechat.org/doc/security/

Reviewed-by: lsix <lsix@users.noreply.github.com>
