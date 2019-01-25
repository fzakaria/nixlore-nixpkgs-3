From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/overlayfs: add test
Date: Fri, 25 Jan 2019 17:31:36 +0000
Message-ID: <54508.c457651257@nixpkgs.nixlore.dev>
In-Reply-To: <54508@nixpkgs.nixlore.dev>
References: <54508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54508#issuecomment-457651257
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remove the rmlint commit. And fixed the append test case. It was wrong before.

The test now successfully runs with Kernel 4.14.
