From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bc: fix for cross
Date: Thu, 18 Jan 2018 17:31:55 +0000
Message-ID: <33478.c358721625@nixpkgs.nixlore.dev>
In-Reply-To: <33478@nixpkgs.nixlore.dev>
References: <33478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33478#issuecomment-358721625
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased onto latest staging, dropped previous attempt to make use of `depsBuildBuild`.

I think this is finally good to go!

Builds for me natively and cross (tested with aarch64).
