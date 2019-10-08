From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Tue, 08 Oct 2019 12:56:47 +0000
Message-ID: <65041.c539499945@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-539499945
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After checking the commit I see that `openmpi` and `magma` also depend on cuda. It stands to reason that these low-level libraries should be using the default version of cuda. Thus I withdraw my previous comment and simply recommend to merge the PR as it stands. @vladmaraev should be able to override his version of cuda locally until nixpkgs moves to cuda 10 (hopefully soon).
