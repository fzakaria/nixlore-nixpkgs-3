From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: add fixed output test case
Date: Mon, 24 Jun 2019 14:16:48 +0000
Message-ID: <63645.c505029604@nixpkgs.nixlore.dev>
In-Reply-To: <63645@nixpkgs.nixlore.dev>
References: <63645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63645#issuecomment-505029604
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that the `downstream` tests won't actually be run when running `nix build -f. bazel.tests`. Is that what you intended @Profpatsch?
