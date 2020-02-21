From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-timeout: disable flaky test
Date: Fri, 21 Feb 2020 12:42:46 +0000
Message-ID: <80718.c589637875@nixpkgs.nixlore.dev>
In-Reply-To: <80718@nixpkgs.nixlore.dev>
References: <80718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80718#issuecomment-589637875
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think test_fix_setup_func_only, test_fix_finalizer_func_only, test_ini_timeout_func_only and test_timeout_marker_inheritance are also flaky (yes, that's a lot, but as I have said, "it's kinda the entire point of the module to make tests flaky").

I would say to try disabling this one first and see how hydra responds.
