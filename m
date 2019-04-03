From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python.pkgs.pyyaml: 3.13 -> 5.1
Date: Wed, 03 Apr 2019 13:24:03 +0000
Message-ID: <57688.c479487397@nixpkgs.nixlore.dev>
In-Reply-To: <57688@nixpkgs.nixlore.dev>
References: <57688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57688#issuecomment-479487397
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Incomplete~ Probably complete list of packages that now fail:
- [x] canmatrix
- [x] canopen
- [x] kaptan (https://github.com/emre/kaptan/pull/151)
- [x] tmuxp
- [ ] jenkins-job-builder
- [x] awscli
- [x] aws-shell
- [x] mt-940
- [x] fints
- [x] conan
- [x] pubs
- [ ] papis (e.g. https://github.com/papis/papis/commit/27347a968f0ed2707143778b47f072e7122c092c#diff-9749353c08ea7f191209501464a46b86, not yet released)
- [x] remarshal
- [x] intake (https://github.com/intake/intake/pull/299)
- [x] vulnix (https://github.com/flyingcircusio/vulnix/pull/49)

Maybe @garbas can create an upstream report for jenkinks-job-builder?

cc @teto @dtzWill regarding papis
