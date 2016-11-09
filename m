From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslog-ng: make sure the service activates
Date: Wed, 09 Nov 2016 19:41:27 +0000
Message-ID: <20211.c259506325@nixpkgs.nixlore.dev>
In-Reply-To: <20211@nixpkgs.nixlore.dev>
References: <20211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20211#issuecomment-259506325
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our syslog-ng is fairly old: 3.6.2. Systemd changed to a monolithic libsystemd in 209 which is supported in syslog-ng since 3.7.1. The current syslog-ng is 3.8.1.

I'm preparing an upgrade which we probably should also port to 16.09.

cc maintainer @rickynils
