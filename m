From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildbot broken by pylint upgrade
Date: Thu, 30 Aug 2018 15:54:16 +0000
Message-ID: <45782.c417370234@nixpkgs.nixlore.dev>
In-Reply-To: <45782@nixpkgs.nixlore.dev>
References: <45782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45782#issuecomment-417370234
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving exclusively to Python 3 has the potential to break configurations, because they are written in Python. This might be fine, but we should be aware of it. See #45789 for more of this discussion.
