From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel security: set nx bit on module ro segments.
Date: Tue, 04 Nov 2014 09:20:45 +0000
Message-ID: <4757.c61612592@nixpkgs.nixlore.dev>
In-Reply-To: <4757@nixpkgs.nixlore.dev>
References: <4757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4757#issuecomment-61612592
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to add those security features, however this flag is a little scary for the performance. I mean, I think it's mostly used for developers that are hacking the memory management. Checking whether a write never happens to read-only memory seems redundant. (pressed the wrong button when commenting sorry).
