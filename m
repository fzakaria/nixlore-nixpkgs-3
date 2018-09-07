From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.spacy_models: update all models to version 2.0.0
Date: Fri, 07 Sep 2018 06:49:49 +0000
Message-ID: <46182.c419340800@nixpkgs.nixlore.dev>
In-Reply-To: <46182@nixpkgs.nixlore.dev>
References: <46182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46182#issuecomment-419340800
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not the maintainer/author, but I think the idea was that these models are too large to include as a dependency to e.g. spaCy. So, you install spaCy and then install the specific models that you need.
