From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Empy array workaround for native stdenv
Date: Sun, 20 Aug 2017 07:23:46 +0000
Message-ID: <28415.c323568730@nixpkgs.nixlore.dev>
In-Reply-To: <28415@nixpkgs.nixlore.dev>
References: <28415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28415#issuecomment-323568730
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unfortunately a mass rebuild & seems the CI is not able to handle this. The Linux version is truncated at 4MB log size and OS X failing due to too many arguments on command line.
