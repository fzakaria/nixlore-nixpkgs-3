From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Thu, 09 Aug 2018 15:11:34 +0000
Message-ID: <44820.c411792409@nixpkgs.nixlore.dev>
In-Reply-To: <44820@nixpkgs.nixlore.dev>
References: <44820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820#issuecomment-411792409
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and FWIW I think the breaking commit in geoclue is [this one](https://gitlab.freedesktop.org/geoclue/geoclue/commit/c0d987984fd709b4c1cf3cfdab08f813c7b119ee), which appears in 4.9. We recently upgraded from 4.8 -> 4.10, which is presumably when this started.
