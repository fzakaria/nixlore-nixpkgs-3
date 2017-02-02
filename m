From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross stdenv: let build package's build deps resolve to native packages
Date: Thu, 02 Feb 2017 21:50:01 +0000
Message-ID: <22387.c277095285@nixpkgs.nixlore.dev>
In-Reply-To: <22387@nixpkgs.nixlore.dev>
References: <22387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22387#issuecomment-277095285
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantrinkle while on one hand I'm wary of changing more things while we have no tests for cross-compiling from Darwin yet, I think this will help with your issue.
