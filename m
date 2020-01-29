From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.28.0 -> 3.31.0 (security, backport)
Date: Wed, 29 Jan 2020 14:56:57 +0000
Message-ID: <78321.c579793264@nixpkgs.nixlore.dev>
In-Reply-To: <78321@nixpkgs.nixlore.dev>
References: <78321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78321#issuecomment-579793264
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (and someone please check if the fixes are actually in there)

The CVE entries usually link to a commit on the master branch. Then look up the corresponding parts in the 3.28-branch to confirm the changes made it to the 3.28 branch.

Checklist:
+ [X] [CVE-2019-19646](https://nvd.nist.gov/vuln/detail/CVE-2019-19646)
+ [ ] [CVE-2019-19645](https://nvd.nist.gov/vuln/detail/CVE-2019-19645)
+ [ ] [CVE-2019-19242](https://nvd.nist.gov/vuln/detail/CVE-2019-19242)
+ [ ] [CVE-2019-19924](https://nvd.nist.gov/vuln/detail/CVE-2019-19924)
+ [ ] [CVE-2019-19925](https://nvd.nist.gov/vuln/detail/CVE-2019-19925)
+ [ ] [CVE-2019-19923](https://nvd.nist.gov/vuln/detail/CVE-2019-19923)
+ [ ] [CVE-2019-19880](https://nvd.nist.gov/vuln/detail/CVE-2019-19880)
+ [ ] [CVE-2019-19244](https://nvd.nist.gov/vuln/detail/CVE-2019-19244)
+ [ ] [CVE-2019-19218](https://nvd.nist.gov/vuln/detail/CVE-2019-19218)
+ [ ] [CVE-2019-19603](https://nvd.nist.gov/vuln/detail/CVE-2019-19603)
+ [ ] [CVE-2019-19317](https://nvd.nist.gov/vuln/detail/CVE-2019-19317)
+ [ ] [CVE-2019-19926](https://nvd.nist.gov/vuln/detail/CVE-2019-19926)
+ [ ] [CVE-2019-19959](https://nvd.nist.gov/vuln/detail/CVE-2019-19959)
+ [ ] [CVE-2019-20218](https://nvd.nist.gov/vuln/detail/CVE-2019-20218)

I will update the PR accordingly.
