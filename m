From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sympy: add antlr4 dep
Date: Fri, 13 Dec 2019 04:52:04 +0000
Message-ID: <75549.c565299625@nixpkgs.nixlore.dev>
In-Reply-To: <75549@nixpkgs.nixlore.dev>
References: <75549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75549#issuecomment-565299625
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair point, only necessary if you need latex parsing (not sure if it's used anywhere else). Shall I change it to an option defaulting to false?
