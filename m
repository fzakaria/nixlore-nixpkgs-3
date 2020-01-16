From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 16 Jan 2020 12:25:35 +0000
Message-ID: <70910.c575128934@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-575128934
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I know the Haskell tensorflow package, because it requires libtensorflow.

tensorflow-haskell hasn't seen much love lately.  There doesn't appear to be anyone working on even updating it for tensorflow-1.15.

We shouldn't use tensorflow-haskell as a reason to keep back tensorflow-2.
