From: "fatbearinc" <fatbearinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: Fix CVE-2015-8863 and CVE-2016-4074
Date: Wed, 27 Jun 2018 09:19:29 +0000
Message-ID: <18908.c400603568@nixpkgs.nixlore.dev>
In-Reply-To: <18908@nixpkgs.nixlore.dev>
References: <18908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18908#issuecomment-400603568
X-GitHub-Login: fatbearinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have both of these CVEs been fixed? Looking at:

[CVE-2016-4074](https://nvd.nist.gov/vuln/detail/CVE-2016-4074)

seems to indicate that the CVE-2016-4074 still apply to jq version 1.5 (not patched). Is this correct?

The page:

[CVE-2015-8863](https://nvd.nist.gov/vuln/detail/CVE-2015-8863)

more clearly shows a patch. However, I'd just like confirmation that both of these CVEs are patched in jq version 1.5.

I'm asking the question because I was just told by a co-worker that a BlackDuck scan reported jq 1.5 and the above 2 CVEs. This would force us to stop using jq until a production version is available that fixes the issues.

Thanks,
Steve
