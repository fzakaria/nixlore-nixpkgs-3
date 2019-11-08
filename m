From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.03] varnish6: add patch for CVE-2019-15892
Date: Fri, 08 Nov 2019 22:48:30 +0000
Message-ID: <73078.r314500225@nixpkgs.nixlore.dev>
In-Reply-To: <73078@nixpkgs.nixlore.dev>
References: <73078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73078#pullrequestreview-314500225
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I also checked the other versions and branches via: https://nvd.nist.gov/vuln/detail/CVE-2019-15892

Release 19.09

    4.1.10 (good)
    5.2.1 (good)
    6.2.1 (good)

Release 19.03

    4.1.10 (good)
    5.2.1 (good)
    6.1.1 (VULN - what this PR addresses)

master

    6.0.5 (good)
    6.2.2 (good)
    6.3.1 (good)

On varnish's release page https://varnish-cache.org/releases/index.html they list:

    6.3.1
    6.2.2
    6.0.5

"All releases not mentioned above are End-Of-Life and unsupported"

This is the reason there is no point release and why @risicle needed to pull the debian patch.

Looks good to me.

Reviewed-by: redvers <redvers@users.noreply.github.com>
