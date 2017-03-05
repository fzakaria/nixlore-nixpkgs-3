From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: 2.3.1 -> 2.3.2 + fixed scmp_sys_resolver
Date: Sun, 05 Mar 2017 17:15:03 +0000
Message-ID: <23303.c284244324@nixpkgs.nixlore.dev>
In-Reply-To: <23303@nixpkgs.nixlore.dev>
References: <23303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23303#issuecomment-284244324
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz @thoughtpolice for reviewing this since you updated libseccomp before.
I haven't tried rebuilding the dependencies but the changelog does not contain anything 'disruptive'.

### ChangeLog
Version 2.3.2 - February 27, 2017
- Achieved full compliance with the CII Best Practices program
- Added Travis CI builds to the GitHub repository
- Added code coverage reporting with the "--enable-code-coverage" configure flag and added Coveralls to the GitHub repository
- Updated the syscall tables to match Linux v4.10-rc6+
- Support for building with Python v3.x
- Allow rules with the -1 syscall if the SCMP_FLTATR_API_TSKIP attribute is set to true
- Several small documentation fixes
