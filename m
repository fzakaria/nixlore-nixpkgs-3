From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs,bcachefs-tools: 20190209
Date: Thu, 14 Feb 2019 02:32:16 +0000
Message-ID: <55499.c463461898@nixpkgs.nixlore.dev>
In-Reply-To: <55499@nixpkgs.nixlore.dev>
References: <55499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55499#issuecomment-463461898
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this bcachefs kernel is version 4.20, I believe the failed test is a result of this issue: https://github.com/NixOS/nixpkgs/issues/54509
