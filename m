From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx -t -c: default configuration configured to write to read-only fs
Date: Mon, 20 May 2019 14:38:57 +0000
Message-ID: <34378.c494015359@nixpkgs.nixlore.dev>
In-Reply-To: <34378@nixpkgs.nixlore.dev>
References: <34378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34378#issuecomment-494015359
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz, you're talking about building nginx with `NGX_HTTP_LOG_PATH` and `NGX_ERROR_LOG_PATH` set to `syslog:server=unix:/dev/log,nohostname,severity=info` and `syslog:server=unix:/dev/log,nohostname,severity=error` respectively?
