From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microbin: 2.1.4 -> 2.2.0
Date: Fri, 01 Jan 2027 12:36:03 +0000
Message-ID: <609975.c8281122950@nixpkgs.nixlore.dev>
In-Reply-To: <609975@nixpkgs.nixlore.dev>
References: <609975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609975#issuecomment-8281122950
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally on x86_64-linux: paste creation and retrieval work, SVG uploads are served as attachments, the admin area stays off without `MICROBIN_ADMIN_PASSWORD`, and the shortener refuses non-http(s) redirect targets.

@NixOS/nixpkgs-merge-bot merge
