From: "titanous" <titanous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 4.3.16 -> 4.3.18
Date: Sun, 02 Nov 2014 21:13:27 +0000
Message-ID: <4769.c61423864@nixpkgs.nixlore.dev>
In-Reply-To: <4769@nixpkgs.nixlore.dev>
References: <4769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4769#issuecomment-61423864
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds fine locally, the build failure is due to the log hitting a 4MB limit on Travis.
