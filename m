From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] torch: add expression for Torch7 the machine-learning framework
Date: Mon, 28 Mar 2016 14:38:20 +0000
Message-ID: <13913.c202420666@nixpkgs.nixlore.dev>
In-Reply-To: <13913@nixpkgs.nixlore.dev>
References: <13913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13913#issuecomment-202420666
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can go ahead with this, if you can verify that 1) nox-review passes on master; 2) that you've performed a properly sandboxed build; 3) and tested that the output of the top-level attr works.
