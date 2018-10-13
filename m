From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-headers: 1.1.82.0 -> 1.1.85
Date: Sat, 13 Oct 2018 12:59:54 +0000
Message-ID: <47702.c429539993@nixpkgs.nixlore.dev>
In-Reply-To: <47702@nixpkgs.nixlore.dev>
References: <47702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47702#issuecomment-429539993
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz sorry about that. I appreciate your feedback and will try to be more careful in the future.

In this particular case I don't see what I should have done differently. ofborg said no other packages are affected (probably because it doesn't catch eval errors), so there was no indication this could break stuff.
