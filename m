From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Perl: disable tests that involve networking
Date: Tue, 03 Jun 2014 13:36:40 +0000
Message-ID: <1905.c44964866@nixpkgs.nixlore.dev>
In-Reply-To: <1905@nixpkgs.nixlore.dev>
References: <1905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1905#issuecomment-44964866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I don't know how much the tests can reveal. However, stdenv isn't rebuilt so often, and for me it's roughly 2-3 hours (a single cheap machine).
