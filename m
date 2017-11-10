From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.2.0 -> 0.2.1
Date: Fri, 10 Nov 2017 06:29:13 +0000
Message-ID: <31460.c343386435@nixpkgs.nixlore.dev>
In-Reply-To: <31460@nixpkgs.nixlore.dev>
References: <31460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31460#issuecomment-343386435
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe lua(jit) should be in propagatedBuildInput (release notes say lua should always be available). I ll try the PR this week end.
