From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot set default cpu frequency governor
Date: Mon, 08 Jul 2019 21:59:43 +0000
Message-ID: <64368.c509407963@nixpkgs.nixlore.dev>
In-Reply-To: <64368@nixpkgs.nixlore.dev>
References: <64368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64368#issuecomment-509407963
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, explicitly setting  `powerManagement.cpuFreqGovernor` should be sufficient.
