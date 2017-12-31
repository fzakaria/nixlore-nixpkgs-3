From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clamav privatetmp
Date: Sun, 31 Dec 2017 16:11:12 +0000
Message-ID: <33228.c354611972@nixpkgs.nixlore.dev>
In-Reply-To: <33228@nixpkgs.nixlore.dev>
References: <33228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33228#issuecomment-354611972
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But protecting only /tmp means a whole lot of the filesystem is exposed, so I'm a bit doubtful this has a real use.

My comment was more to suggest going in the opposite direction of this PR, i.e. add more not fewer restrictions, I didn't intend to say that we should not merge this in the interim, if there's a need for it.
