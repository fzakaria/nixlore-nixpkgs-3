From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionbalance: init at 0.2.0
Date: Mon, 15 Jun 2020 15:53:34 +0000
Message-ID: <82638.c644219014@nixpkgs.nixlore.dev>
In-Reply-To: <82638@nixpkgs.nixlore.dev>
References: <82638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82638#issuecomment-644219014
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a ModuleNotFoundError when running this. Never used onionbalance before, so I could be missing config, but I don't think so.

The error I get is:
~~~
Traceback (most recent call last):
  File "/nix/store/6sh0pn2ss0jqnjq4l5mzvrqfaj25ys6f-onionbalance-0.2.0/bin/.onionbalance-wrapped", line 6, in <module>
    from onionbalance.manager import main
  File "/nix/store/6sh0pn2ss0jqnjq4l5mzvrqfaj25ys6f-onionbalance-0.2.0/lib/python3.7/site-packages/onionbalance/manager.py", line 11, in <module>
    from setproctitle import setproctitle  # pylint: disable=no-name-in-module
ModuleNotFoundError: No module named 'setproctitle'
~~~
