From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove uses of crossConfig and add strictDeps
Date: Wed, 16 May 2018 18:34:34 +0000
Message-ID: <40539.c389621592@nixpkgs.nixlore.dev>
In-Reply-To: <40539@nixpkgs.nixlore.dev>
References: <40539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40539#issuecomment-389621592
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg So I need to do one of "crossConfig = true;` or `strictDeps = true;` to solve issues like https://github.com/NixOS/nixpkgs/issues/40013, which affect 18.03 too. I rather not tell people to use the thing that will and should be gone in 18.09.
