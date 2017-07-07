From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Refactor meta checks
Date: Fri, 07 Jul 2017 17:04:57 +0000
Message-ID: <27045.c313738647@nixpkgs.nixlore.dev>
In-Reply-To: <27045@nixpkgs.nixlore.dev>
References: <27045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27045#issuecomment-313738647
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I think so. Not reevaluated `lib` seemed to narrow the gap for me. Also, there's more low hanging fruit of non-closure lambda lifting to be done in the follow-up PR.
