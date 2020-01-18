From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: 2015-11-09 -> 2019-02-07
Date: Sat, 18 Jan 2020 20:31:57 +0000
Message-ID: <77703.c575935876@nixpkgs.nixlore.dev>
In-Reply-To: <77703@nixpkgs.nixlore.dev>
References: <77703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77703#issuecomment-575935876
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: why staging? This is has a really limited rebuild impact. Additionally it doesn't have a wide-ranging impact that needs to be tested with other packages, mainly bootloader tests and the isos.

Am I missing something?
