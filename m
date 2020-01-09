From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please update Firefox to 72.0.1, Firefox ESR to 68.4.1 to fix a security vulnerability exploited in the wild (CVE-2019-17026)
Date: Thu, 09 Jan 2020 19:09:37 +0000
Message-ID: <77361.c572708765@nixpkgs.nixlore.dev>
In-Reply-To: <77361@nixpkgs.nixlore.dev>
References: <77361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77361#issuecomment-572708765
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I am not sure whether Firefox ESR has been updated too. I can see https://github.com/NixOS/nixpkgs/pull/77292/commits/18e4675e85002d00f0fca45793b8a915db07a9d3 that suggests that ESR 68.4.0 has been added, but not version **68.4.1** which is the one with the security fix.

Regarding NixOS 19.03, I would suggest that firefox is marked as insecure in case there are no plans of updating it (I can submit a PR if you think that's ok).

Would it be possible to reopen the issue until this comment is addressed please? Thanks.
