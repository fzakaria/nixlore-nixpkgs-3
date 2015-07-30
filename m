From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: 0.3.9 -> 0.3.10
Date: Thu, 30 Jul 2015 19:45:15 +0000
Message-ID: <9007.c126452373@nixpkgs.nixlore.dev>
In-Reply-To: <9007@nixpkgs.nixlore.dev>
References: <9007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9007#issuecomment-126452373
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Mentioning that there were several test failures all related to numerical accuracy would have saved some time. (As a general rule, there is no point in writing tests that depend on numerical accuracy, as they will always fail on some OS, on some platform, somewhere, unless the tolerance is pointlessly large. I had hoped the Julia folks would be acquainted with this fact.)
