From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow chromium build is blocking channels
Date: Thu, 26 Apr 2018 17:14:51 +0000
Message-ID: <39476.c384719326@nixpkgs.nixlore.dev>
In-Reply-To: <39476@nixpkgs.nixlore.dev>
References: <39476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39476#issuecomment-384719326
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1: we have `requiredSystemFeatures = [ "big-parallel" ];` there already.  Maybe the number of jobs on those machines should be lower (keeping the same `--cores`).
