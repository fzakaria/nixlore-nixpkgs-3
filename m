From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Pass shellcheck and other cleanups
Date: Thu, 03 Aug 2017 23:16:36 +0000
Message-ID: <27879.c320114854@nixpkgs.nixlore.dev>
In-Reply-To: <27879@nixpkgs.nixlore.dev>
References: <27879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27879#issuecomment-320114854
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/27672 I made cc-wrapper robust with undefined variables with `set -u`. That makes me extra confident in this commit, as it is included in that.
