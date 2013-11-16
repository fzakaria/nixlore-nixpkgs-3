From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg: new package
Date: Sat, 16 Nov 2013 16:09:23 +0000
Message-ID: <1220.c28629760@nixpkgs.nixlore.dev>
In-Reply-To: <1220@nixpkgs.nixlore.dev>
References: <1220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1220#issuecomment-28629760
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zoomulator: I pushed it to master after doing some whitespace fixes, quoting shell variables and adding meta.platforms = linux (so that we can track build success/failure in hydra and making it available in the binary channel).

nanomsg looks interesting. It also reminds me of having to try out zeromq someday.
