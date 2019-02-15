From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] improve perl shebang lines by switching to `use lib ...;`
Date: Fri, 15 Feb 2019 08:22:18 +0000
Message-ID: <55786.c463949303@nixpkgs.nixlore.dev>
In-Reply-To: <55786@nixpkgs.nixlore.dev>
References: <55786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55786#issuecomment-463949303
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat off-topic. How about the latency due to stat calls with the old and new method? I know in case of Python we should avoid many different `site-packages` folders because it's really bad for performance when doing imports.
