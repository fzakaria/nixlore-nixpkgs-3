From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Wed, 22 Apr 2020 21:35:34 +0000
Message-ID: <66366.c618053334@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-618053334
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Sometimes the goal is not to run `venv` or `virtualenv`, but to run a third-party script that itself invokes `venv` or `virtualenv` in a way that’s difficult to disentangle from the script. We ought to be able to make that work without manual hacking.
