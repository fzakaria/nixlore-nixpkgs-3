From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Structured patches
Date: Thu, 26 Apr 2018 12:04:07 +0000
Message-ID: <39392.c384616342@nixpkgs.nixlore.dev>
In-Reply-To: <39392@nixpkgs.nixlore.dev>
References: <39392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39392#issuecomment-384616342
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vulnix` (which is used to prepare the weekly vulnerability roundups has a very simple approach to metadata: security patches should contain a CVE identifier in their name (either filename or `name` attribute when using fetchpatch).
