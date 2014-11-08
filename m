From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add gitlab and gitlab-shell.
Date: Sat, 08 Nov 2014 13:00:13 +0000
Message-ID: <4796.c62256914@nixpkgs.nixlore.dev>
In-Reply-To: <4796@nixpkgs.nixlore.dev>
References: <4796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4796#issuecomment-62256914
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm logging unicorn output to the syslog now in a really ugly way after wasting hours on trying to add a syslogger module: I just dumped a syslogger class directly in the unicorn config.
