From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remove need for Gemfile
Date: Mon, 15 Feb 2016 01:23:10 +0000
Message-ID: <12818.c184018979@nixpkgs.nixlore.dev>
In-Reply-To: <12818@nixpkgs.nixlore.dev>
References: <12818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12818#issuecomment-184018979
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I don't think this is going to work for e.g. Rails apps (they call `Bundler.setup`, which will fail without access a `Gemfile` & `Gemfile.lock`).
