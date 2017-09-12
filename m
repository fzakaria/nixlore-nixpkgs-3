From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Tue, 12 Sep 2017 20:31:36 +0000
Message-ID: <25426.c328975624@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#issuecomment-328975624
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well... I guess I dreamed about writing the comment here because it did not happen'

I have made some small kubernetes test abstraction and added dns, e2e and rbac tests, note that when e2e will be adjusted, we will not need rbac test because e2e should take care of it along with a bunch of other cases.

Also, rebased to master at the time.

PS: travis-ci said: no space left on device
