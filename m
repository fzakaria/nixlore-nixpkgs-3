From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: fix build on x86_64-netbsd
Date: Sun, 20 Dec 2026 02:18:15 +0000
Message-ID: <602357.r6427624186@nixpkgs.nixlore.dev>
In-Reply-To: <602357@nixpkgs.nixlore.dev>
References: <602357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602357#pullrequestreview-6427624186
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220021815.5wdD_z_tcpcFYrMmXSw94U8dIJc2t98aXxPVdPfsAKY@z>

Disabling NLS also drops Bash translations. We can keep them by setting `-D_GL_INLINE=inline` instead
