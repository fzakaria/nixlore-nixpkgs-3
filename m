From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nikola: included media directive needs micawber (Python Module)
Date: Sun, 14 Jan 2018 14:05:06 +0000
Message-ID: <33825.c357514035@nixpkgs.nixlore.dev>
In-Reply-To: <33825@nixpkgs.nixlore.dev>
References: <33825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33825#issuecomment-357514035
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like an *optional* dependency to me. In that case, you could package this optional dependency and add it to the closure with `python.withpackages`.
