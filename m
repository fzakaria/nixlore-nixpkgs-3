From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.23.0 -> 0.26.0
Date: Wed, 10 Feb 2016 09:16:01 +0000
Message-ID: <12572.c182268686@nixpkgs.nixlore.dev>
In-Reply-To: <12572@nixpkgs.nixlore.dev>
References: <12572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12572#issuecomment-182268686
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check python files you got installed in `/nix/store/vw4g9ysfj2xzkjddidliginqw3wsk775-mesos-0.26.0/lib/python2.7/site-packages/mesos`? There should be `http.py` after my last change.
Besides that travis behaves strange now and it doesn't seem to be related to `PYTHONPATH` change.
