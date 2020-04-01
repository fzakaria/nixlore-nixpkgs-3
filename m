From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.salmon-mail: 3.1.1 -> 3.2.0
Date: Wed, 01 Apr 2020 18:48:33 +0000
Message-ID: <82166.c607427819@nixpkgs.nixlore.dev>
In-Reply-To: <82166@nixpkgs.nixlore.dev>
References: <82166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82166#issuecomment-607427819
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the test suite, mine looks like a legitimate error. The dummy `END()` method does not in fact take an `anything` argument.

Also doesn't help that his test suite is hand done, and not using a normal testing framework
