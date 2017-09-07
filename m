From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.buildEnv: install out and lib outputs
Date: Thu, 07 Sep 2017 23:24:30 +0000
Message-ID: <29079.c327954611@nixpkgs.nixlore.dev>
In-Reply-To: <29079@nixpkgs.nixlore.dev>
References: <29079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29079#issuecomment-327954611
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Caffe _is_ actually a Python library (it has Python bindings). The problem is that because they are installed in `out` and the default output is `bin` `buildEnv` gets confused now.
