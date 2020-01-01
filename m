From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: Revert rubygems to 3.0.6 for ruby 2.6 and earlier
Date: Wed, 01 Jan 2020 04:16:12 +0000
Message-ID: <76757.c570019366@nixpkgs.nixlore.dev>
In-Reply-To: <76757@nixpkgs.nixlore.dev>
References: <76757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76757#issuecomment-570019366
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I thought it did, but my test must have been wrong. I tested `vagrant.override { ruby = ruby_2_7; }` on top of this patch, which works, but without this patch, it still fails in the same way. So Ruby 2.6 must have been leaking in to my test somewhere.
