From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Add gssapi patch used by other major distros
Date: Sat, 02 Jan 2016 13:03:45 +0000
Message-ID: <12079.c168389058@nixpkgs.nixlore.dev>
In-Reply-To: <12079@nixpkgs.nixlore.dev>
References: <12079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12079#issuecomment-168389058
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that we need extra package for this patch without any modification of current open ssh.
You can create override of openssh in `all-packages`.
