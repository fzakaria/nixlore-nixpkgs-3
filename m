From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Tue, 13 Nov 2018 07:53:12 +0000
Message-ID: <45950.c438169768@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-438169768
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, that seems to be the cause ([which is now upstream](https://gitlab.freedesktop.org/gstreamer/gst-python/commit/af4ade37435fcc31c8489f4d7c7496fef5f74b05)). I think the trigger is having `/nix/store/yn8wyvy3j5hry11rjiwr3062k0dv1rjf-python3.6-gst-python-1.14.2/lib/python3.6/site-packages/` in `PYTHONPATH`.
