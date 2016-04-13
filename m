From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: darwin configuration-common
Date: Wed, 13 Apr 2016 13:10:41 +0000
Message-ID: <14609.c209432289@nixpkgs.nixlore.dev>
In-Reply-To: <14609@nixpkgs.nixlore.dev>
References: <14609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14609#issuecomment-209432289
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not. That aspect of this PR is because the current situation is that tests are disabled in only the current version, making LTS package sets that contain an older release stop working when new LTS releases are defined.

I'll take a look at getting it addressed upstream for the future.
