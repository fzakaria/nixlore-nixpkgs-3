From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: use PyPI mirror
Date: Tue, 26 Apr 2016 14:02:42 +0000
Message-ID: <15001.c214755422@nixpkgs.nixlore.dev>
In-Reply-To: <15001@nixpkgs.nixlore.dev>
References: <15001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15001#issuecomment-214755422
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only concern with this is we're now codifying that `pypi` is the old style pypi URLs. In fact, PyPI has changed their URLs and are only providing these old style redirects as a favor for packagers like us. Given the rest of @FRidh's goals, I think it would be wiser to rename the `pypi` mirror to `pypi-v1` (or whatever) so then we have an easier time moving forward by calling the newer style URLs `pypi-v2`.
