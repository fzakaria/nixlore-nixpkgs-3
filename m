From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redland: update callers to librdf_redland, add alias in haskell common configuration
Date: Thu, 24 Dec 2026 20:09:38 +0000
Message-ID: <606384.c8044994215@nixpkgs.nixlore.dev>
In-Reply-To: <606384@nixpkgs.nixlore.dev>
References: <606384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606384#issuecomment-8044994215
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is not an improvement and breaks the `redland` top-level attribute without a warning (adding warnings and deprecation phases is how this is handled usually).

> PR Summary Generated with Gemini 4

This violates our policy directly: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#use-of-llm-output-in-prose
