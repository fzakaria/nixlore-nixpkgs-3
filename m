From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce isBootstrap for conditionals
Date: Sat, 21 Jul 2018 21:30:04 +0000
Message-ID: <43439.c406824666@nixpkgs.nixlore.dev>
In-Reply-To: <43439@nixpkgs.nixlore.dev>
References: <43439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43439#issuecomment-406824666
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative I've been thinking about is making the allowed set of packages strict somehow, to make introducing dependencies explicit.
