From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golly: not drawing center area
Date: Thu, 23 Mar 2017 15:40:34 +0000
Message-ID: <24204.c288760431@nixpkgs.nixlore.dev>
In-Reply-To: <24204@nixpkgs.nixlore.dev>
References: <24204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24204#issuecomment-288760431
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, maybe `golly-beta` would work better for you, although the chances
are not too high.

Actually, what _should_ fix something is what I have just pushed to 
master: a switch to fresher wxGTK.
