From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masscan: init at 2016-11-03
Date: Mon, 06 Feb 2017 23:09:26 +0000
Message-ID: <22438.c277844528@nixpkgs.nixlore.dev>
In-Reply-To: <22438@nixpkgs.nixlore.dev>
References: <22438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22438#issuecomment-277844528
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj the error message says it fails to find `gcc`; perhaps the build script could be patched to simply use `cc`. If it truly needs `gcc`, it could be added to the inputs.
