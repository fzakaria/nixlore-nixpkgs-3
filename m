From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lolcat clashes with travis
Date: Thu, 17 May 2018 16:54:50 +0000
Message-ID: <40674.c389935933@nixpkgs.nixlore.dev>
In-Reply-To: <40674@nixpkgs.nixlore.dev>
References: <40674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40674#issuecomment-389935933
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downside with environment variables is that they tend to leak to sub-processes. Considering issues like these only occur when installing in a profile, do you think it would be possible to use multiple outputs with a default `bin/` output?
