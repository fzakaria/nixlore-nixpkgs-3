From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/prometheus-exporters: split into single tests
Date: Fri, 31 May 2019 22:57:43 +0000
Message-ID: <62329.r244549781@nixpkgs.nixlore.dev>
In-Reply-To: <62329@nixpkgs.nixlore.dev>
References: <62329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62329#pullrequestreview-244549781
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Since different VM instances for each exporter were used previously this shouldn't noticeably increase the load on Hydra.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
