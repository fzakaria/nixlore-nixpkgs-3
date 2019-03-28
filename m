From: "adamgay" <adamgay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS services.gitlab-runner builds fail
Date: Thu, 28 Mar 2019 04:11:49 +0000
Message-ID: <53985.c477440586@nixpkgs.nixlore.dev>
In-Reply-To: <53985@nixpkgs.nixlore.dev>
References: <53985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53985#issuecomment-477440586
X-GitHub-Login: adamgay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting an identical issue, identical setup. Docker executor runs well, but not exactly what I need.

The workaround listed also allows me to use `shell`.
