From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: support for native messaging hosts in wrapper
Date: Mon, 13 Nov 2017 08:41:49 +0000
Message-ID: <31572.c343849384@nixpkgs.nixlore.dev>
In-Reply-To: <31572@nixpkgs.nixlore.dev>
References: <31572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31572#issuecomment-343849384
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel not sure if a rebuild is worse than requiring user namespaces on non-NixOS Linux in this case

Given that Firefox 57 (with Big Changes™) is expected this week, if we check the patch with the new version first, most users won't even get an extra rebuild.
