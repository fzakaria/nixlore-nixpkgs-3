From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.7.0 -> 1.8.1
Date: Sun, 24 Nov 2019 14:47:41 +0000
Message-ID: <60826.c557895562@nixpkgs.nixlore.dev>
In-Reply-To: <60826@nixpkgs.nixlore.dev>
References: <60826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60826#issuecomment-557895562
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Firefox bug is still open, which means they can't handle libvpx 1.8.0.

Should we go ahead with @dtzWill's approach of making Firefox use its vendored libvpx instead of the nixpkgs provided one?

He said

> fixes the worst of the breakage

so I am not sure what the non-worst of it is :)
