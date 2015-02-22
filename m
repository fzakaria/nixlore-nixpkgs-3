From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: remove broken default 'config'
Date: Sun, 22 Feb 2015 12:53:04 +0000
Message-ID: <6512.c75434123@nixpkgs.nixlore.dev>
In-Reply-To: <6512@nixpkgs.nixlore.dev>
References: <6512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6512#issuecomment-75434123
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas: And you agree that a default config is "impossible" for HAProxy?

Do you think there is any benefit in configuring haproxy.conf with multiple nixos options, rather than having the user provide the full text contents of that file? I haven't used haproxy before, so I don't know all its "knobs", and whether some parts of it will benefit from nixos options. My first impression is that it is less confusing if we just tell users to provide the plain text config themselves. (That way the upstream documentation can be used directly.)
