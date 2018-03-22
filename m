From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impureUseNativeOptimizations: add stdenv adapter
Date: Thu, 22 Mar 2018 14:50:52 +0000
Message-ID: <37600.c375333892@nixpkgs.nixlore.dev>
In-Reply-To: <37600@nixpkgs.nixlore.dev>
References: <37600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37600#issuecomment-375333892
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wondering--do you need to build all dependencies this way too? If not, a trick I've used in the past is to build a variants with different architecture assumptions (supported vector instructions, etc.).  Not always possible and possibly more of a hassle but it does retain Nix purity :).
