From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname disappears after starting DHCP
Date: Mon, 08 Apr 2019 19:54:25 +0000
Message-ID: <36878.c480982241@nixpkgs.nixlore.dev>
In-Reply-To: <36878@nixpkgs.nixlore.dev>
References: <36878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36878#issuecomment-480982241
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's part 2 of my explanation. What should also work is using `xhost` to authorise the new hostname, or simply restarting only the X server (logging out should be enough for this). Parts 1 and 3 are still problematic though.
