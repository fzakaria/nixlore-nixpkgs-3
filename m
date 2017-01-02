From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Mon, 02 Jan 2017 10:50:13 +0000
Message-ID: <21416.rc94308222@nixpkgs.nixlore.dev>
In-Reply-To: <21416.patch.7ebcada02028@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev> <21416.patch.7ebcada02028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#discussion_r94308222
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mesos_test.py b/nixos/tests/mesos_test.py
> @@ -0,0 +1,72 @@
> [...]
> +
> +class NixosTestScheduler(Scheduler):
> +    def __init__(self):
> +        self.master_ip = sys.argv[1]
> +        self.download_uri = sys.argv[2]
> +
> +    def resourceOffers(self, driver, offers):
> +        log("XXX got resource offer")

XXX -> NixosTestScheduler?
