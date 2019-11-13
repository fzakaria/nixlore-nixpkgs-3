From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nginx perl modules
Date: Wed, 13 Nov 2019 11:24:10 +0000
Message-ID: <73198.c553360902@nixpkgs.nixlore.dev>
In-Reply-To: <73198@nixpkgs.nixlore.dev>
References: <73198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73198#issuecomment-553360902
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then maybe create a way (like overriding `perl` argument to `null` or something) to build without perl? Nginx sounds like something useful on closure-size-conscious VMs and also small cross-compilation targets where Perl might not be reliable yet.
