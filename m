From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpdf: 4.00 -> 4.02
Date: Tue, 12 Nov 2019 18:49:17 +0000
Message-ID: <68616.c553054883@nixpkgs.nixlore.dev>
In-Reply-To: <68616@nixpkgs.nixlore.dev>
References: <68616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68616#issuecomment-553054883
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sikmir You're waiting on a 5.0 release that will have patches for those cve's, or is it that patches have been committed but they're not included in a release? If they're committed we could just apply those here.

I don't wait for 5.0, as far as I have no idea about when 5.0 is going out or when fixes will be done, I've just quoted [official security fixes page](https://www.xpdfreader.com/security-fixes.html).

> @sikmir Can you move the knownVulnerabilities to a separate commit? Otherwise LGTM.

Done.
