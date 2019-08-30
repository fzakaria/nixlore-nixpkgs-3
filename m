From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.nixpart0: disable for python3
Date: Fri, 30 Aug 2019 03:34:03 +0000
Message-ID: <67665.c526442647@nixpkgs.nixlore.dev>
In-Reply-To: <67665@nixpkgs.nixlore.dev>
References: <67665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67665#issuecomment-526442647
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say no, the purpose of the PR is to prevent the python3Package.nixpart0 from attempting to build. if someone wants to fix the aarch64 build of `multipath-tools`, then that would be the concern of a differnt issue/PR.
