From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 4 new audio derivations
Date: Tue, 22 Sep 2015 22:35:07 +0000
Message-ID: <10006.c142440740@nixpkgs.nixlore.dev>
In-Reply-To: <10006@nixpkgs.nixlore.dev>
References: <10006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10006#issuecomment-142440740
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but I don't think we should be packaging proprietary Windows packages (which `vstsdk` and `asiosdk` appear to be, though they lack a description). (Precedent: https://github.com/NixOS/nixpkgs/pull/7597)

Also, the use of `requireFile` makes it impossible to install this automatically.
