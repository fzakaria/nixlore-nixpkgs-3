From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: configure dhparams generation for ssl_dh
Date: Sat, 21 Apr 2018 08:02:21 +0000
Message-ID: <39288.c383276331@nixpkgs.nixlore.dev>
In-Reply-To: <39288@nixpkgs.nixlore.dev>
References: <39288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39288#issuecomment-383276331
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have `systemd-random-seed.service` to hopefully circumvent this. Might be only not available on the first early boot.
