From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discord: 0.0.5 -> 0.0.8 [backport to release-18.09]
Date: Wed, 16 Jan 2019 04:05:11 +0000
Message-ID: <54018.c454644560@nixpkgs.nixlore.dev>
In-Reply-To: <54018@nixpkgs.nixlore.dev>
References: <54018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54018#issuecomment-454644560
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, I feel a bit silly. The 'performance issues' were due to me trying to build and run the package from release-18.09 on my system running NixOS master. So that's a non-issue, as the package build off master works with no performance issues on my system.

I'm guessing release-18.09 will also be just fine if I do a full system rebuild based off of it, will try that tonight and report back.
