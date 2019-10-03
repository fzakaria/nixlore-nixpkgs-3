From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spacy: 2.2.0 -> 2.2.1
Date: Thu, 03 Oct 2019 16:26:29 +0000
Message-ID: <70333.c538019947@nixpkgs.nixlore.dev>
In-Reply-To: <70333@nixpkgs.nixlore.dev>
References: <70333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70333#issuecomment-538019947
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how does this play with the large model update you did?

The model update updated all models to version 2.2.0. However, there was a bug in spaCy for Dutch, which requires updating just this model to version 2.2.1 (the other models are still at 2.2.0).
