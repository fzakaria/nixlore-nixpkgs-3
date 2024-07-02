From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC 55 - Remove inactive Nixpkgs committers
Date: Tue, 02 Jul 2024 08:51:06 +0000
Message-ID: <88867.c2202362215@nixpkgs.nixlore.dev>
In-Reply-To: <88867@nixpkgs.nixlore.dev>
References: <88867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88867#issuecomment-2202362215
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> There are some committers [leaving](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+label%3A%228.has%3A+maintainer-list+%28update%29%22+is%3Aclosed+created%3A2024-07-01+) recently. I notice that some (maybe all) of them are still listed in the [nixpkgs-committers team](https://github.com/orgs/NixOS/teams/nixpkgs-committers). Does that mean they still have commit access? Should we remove their commit access?

Sorry, I should have probably created a dedicated issue for this instead of hijacking this issue.  I know that this is not the case RFC55 is designed for.  I post it here merely to let people know about this.


To me, the commit access is for helping maintain Nixpkgs.  If someone leaves, it makes senses to remove their commit access.  Of course, they can ask for it again if they return in the future (similar to what @Janik-Haag [says][1]).

> considering that the new governance decision structure might be based on the commiter role.

I didn't consider this.  This is indeed an interesting point.

---

Anyway, my goal of letting people be aware of this is reached.

[1]: https://github.com/NixOS/nixpkgs/issues/88867#issuecomment-1885705193
