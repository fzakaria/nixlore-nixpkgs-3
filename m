From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: souffle-1.2.0 doesn't compile on darwin; lsb-release is not supported
Date: Wed, 02 May 2018 22:22:39 +0000
Message-ID: <39854.c386139844@nixpkgs.nixlore.dev>
In-Reply-To: <39854@nixpkgs.nixlore.dev>
References: <39854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39854#issuecomment-386139844
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think lsb_release should be depended on in Nixpkgs. Anyway, it looks like it is optional:

https://github.com/souffle-lang/souffle/pull/149
