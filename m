From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: 0.21.0 -> 0.22.0
Date: Wed, 06 May 2015 07:32:31 +0000
Message-ID: <7722.c99355364@nixpkgs.nixlore.dev>
In-Reply-To: <7722@nixpkgs.nixlore.dev>
References: <7722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7722#issuecomment-99355364
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I also realized that the `$PYTHONPATH` was wrong for the `$out/bin/mesos-*` programs - they should only include `$out/libexec/mesos/python`. My last commit fixes that.
