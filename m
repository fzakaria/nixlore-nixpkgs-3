From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] No Net::Ping test in building perl-5.16.3
Date: Thu, 30 Jan 2014 08:00:52 +0000
Message-ID: <1632.c33667001@nixpkgs.nixlore.dev>
In-Reply-To: <1632@nixpkgs.nixlore.dev>
References: <1632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1632#issuecomment-33667001
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the test should do no harm, as we don't want to run  it anyway. For testing/merging workflow, this is the same problem as #1633 (perl is inevitably stdenv-changing).
