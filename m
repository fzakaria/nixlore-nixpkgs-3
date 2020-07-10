From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add missing dependency on gnugrep
Date: Fri, 10 Jul 2020 17:26:27 +0000
Message-ID: <86662.r446573348@nixpkgs.nixlore.dev>
In-Reply-To: <86662@nixpkgs.nixlore.dev>
References: <86662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86662#pullrequestreview-446573348
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff LGTM.

@Profpatsch this isn't clear from the limited diff context but that line is actually part of the wrapper (`$out/bin/chromium`) and as a result it is actually executed at runtime instead of in the build sandbox.

Reviewed-by: primeos <primeos@users.noreply.github.com>
