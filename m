From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdc: init at 9.3.0
Date: Fri, 28 Feb 2020 15:01:00 +0000
Message-ID: <69144.c592551161@nixpkgs.nixlore.dev>
In-Reply-To: <69144@nixpkgs.nixlore.dev>
References: <69144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69144#issuecomment-592551161
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, seems to work, but it's still a bit ugly and I don't know how to prevent all -idirafter flags, or why libphobos doesn't want to be built in parallel.
