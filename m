From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iperf3: symlink manpage to iperf & split man output
Date: Tue, 04 Jun 2019 09:32:47 +0000
Message-ID: <62610.r245332688@nixpkgs.nixlore.dev>
In-Reply-To: <62610@nixpkgs.nixlore.dev>
References: <62610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62610#pullrequestreview-245332688
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If we change the iperf3 binary to iperf, we also need the iperf2 binary to be called iperf2 with an iperf symlink. `meta.priority` can be used to modify which iperf symlink will be use when both are in the same environment.
