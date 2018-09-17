From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Mon, 17 Sep 2018 15:49:56 +0000
Message-ID: <45960.c422069759@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-422069759
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm: apparently Hydra already has retried them, possibly in some other jobset or due to some dependency, which is why the log showed only a successful build.  I "restarted" it to make it green.  _Unfortunately we don't support multiple logs per *.drv file._
