From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.10.4 -> 1.10.5
Date: Sun, 24 Jun 2018 10:23:08 +0000
Message-ID: <42498.c399745686@nixpkgs.nixlore.dev>
In-Reply-To: <42498@nixpkgs.nixlore.dev>
References: <42498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42498#issuecomment-399745686
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir _test kubernetes_ does not run any tests, unfortunately. Lets try to run the testcases individually, but ofborg might fail due to resource exhaustion. Some kind of sensible testcase rewrite is on my todo list.

@GrahamcOfBorg test kubernetes.rbac.singlenode kubernetes.rbac.multinode kubernetes.dns.singlenode kubernetes.dns.multinode
