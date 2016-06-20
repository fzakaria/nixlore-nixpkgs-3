From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC: Split docs
Date: Mon, 20 Jun 2016 13:21:01 +0000
Message-ID: <16167.c227139878@nixpkgs.nixlore.dev>
In-Reply-To: <16167@nixpkgs.nixlore.dev>
References: <16167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16167#issuecomment-227139878
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the paths can't be configured easily, you could try to pass a `buildEnv` of both outputs to hoogle when buliding it.
