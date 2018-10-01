From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux kernel: increase build timeout from 2 to 4 hrs
Date: Mon, 01 Oct 2018 15:49:39 +0000
Message-ID: <47564.c425958491@nixpkgs.nixlore.dev>
In-Reply-To: <47564@nixpkgs.nixlore.dev>
References: <47564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47564#issuecomment-425958491
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backported in 10eec001313582d92e9881dcb57cb91364035be6.

@vcunat @samueldr on 18.09, previous timeout was still the default 1 hour, which may explain the aarch64 issues. It had been increased to 2hrs on master before.
