From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/httpd: rename apache log files to have a .log file extension
Date: Wed, 30 Jan 2019 22:57:17 +0000
Message-ID: <54529.c459144011@nixpkgs.nixlore.dev>
In-Reply-To: <54529@nixpkgs.nixlore.dev>
References: <54529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54529#issuecomment-459144011
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving to journald is completely different issue (and, I'd say, optional one!). I'd merge this, but I wonder if it requires release notes.

Also, logrotate should understand `/var/log/httpd/*`, why not?
