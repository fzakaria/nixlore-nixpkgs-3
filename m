From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CUPS version bump.
Date: Thu, 12 Jun 2014 08:19:06 +0000
Message-ID: <2906.c45841591@nixpkgs.nixlore.dev>
In-Reply-To: <2906@nixpkgs.nixlore.dev>
References: <2906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2906#issuecomment-45841591
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's not clear whether those extensive changes from #1120 are really necessary; it's quite possible that a simple version bump such as the one from this PR suffices. It does need testing, though. @edwtjo, could you please try whether the updated CUPS installation prints okay for you?
