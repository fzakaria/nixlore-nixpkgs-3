From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS testing framework does not log stdout
Date: Mon, 16 Oct 2017 20:02:10 +0000
Message-ID: <30478.c337020112@nixpkgs.nixlore.dev>
In-Reply-To: <30478@nixpkgs.nixlore.dev>
References: <30478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30478#issuecomment-337020112
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find that interface unintuitive. I wish there was a separate command to extract stdout/stderr from a command and into perl, and that succeed() and fail() simply logged both stdout/stderr. Oh well :-)
