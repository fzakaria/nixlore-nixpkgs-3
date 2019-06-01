From: "jarjee" <jarjee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Sat, 01 Jun 2019 00:20:04 +0000
Message-ID: <40082.c497895837@nixpkgs.nixlore.dev>
In-Reply-To: <40082@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#issuecomment-497895837
X-GitHub-Login: jarjee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just noticed #35298, so I'll also have a look and see if we need any of those patches.

Since we're also adding new packages, I'm thinking we'll also need to look at updating the tests so we test the different mongodb versions as well.

Also, I realise that I need to update the mongodb service as well, to allow changing the mongodb version you want to run.
