From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writefreely: init at 0.10.0
Date: Fri, 12 Jul 2019 08:43:37 +0000
Message-ID: <64564.c510804676@nixpkgs.nixlore.dev>
In-Reply-To: <64564@nixpkgs.nixlore.dev>
References: <64564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64564#issuecomment-510804676
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error comes from not running https://github.com/writeas/writefreely/blob/develop/Makefile#L113
We'll probably need a separate drv for the go-bindata executable.
