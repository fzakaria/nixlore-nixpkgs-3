From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: move licenseAccepted condition to androidsdk
Date: Thu, 31 Jan 2019 15:31:20 +0000
Message-ID: <54915.c459387261@nixpkgs.nixlore.dev>
In-Reply-To: <54915@nixpkgs.nixlore.dev>
References: <54915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54915#issuecomment-459387261
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it gets kind of awkward with determining each of these right now. I think the situation can improve over time though.

The end goal will be to make a fully built Android toolchain. We are already like 90% of the way there. The big thing left is building BIONIC from source. But until then I want to make sure we keep most of Nixpkgs at least partly Android-compatible.
