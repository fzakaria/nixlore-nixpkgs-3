From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: python-openid: move django and twill to checkInputs
Date: Thu, 31 Jan 2019 09:13:21 +0000
Message-ID: <54949.c459271343@nixpkgs.nixlore.dev>
In-Reply-To: <54949@nixpkgs.nixlore.dev>
References: <54949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54949#issuecomment-459271343
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might indirectly if I forgot to add those dependencies somewhere up the dependency tree and it just happened to work because they were propagated.

The quicktests passing is good enough for me though. Thanks for caring about the closure size :)
