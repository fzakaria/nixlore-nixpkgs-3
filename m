From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: expose cc-wrapper script
Date: Tue, 27 Aug 2019 19:18:32 +0000
Message-ID: <65813.c525445200@nixpkgs.nixlore.dev>
In-Reply-To: <65813@nixpkgs.nixlore.dev>
References: <65813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65813#issuecomment-525445200
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the main one of `CC`? `named_cc` is set to that. You might want to make a staging one where `[ "gcc" "clang" "g++" "clang++" ]` is the default or something. OTOH you might want to distinguish between ones that are optionally there and ones that are mandatorily there.
