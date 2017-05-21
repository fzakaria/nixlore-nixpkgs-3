From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cvc4: 1.5pre-smtcomp2016 -> 1.5pre-20170514
Date: Sun, 21 May 2017 14:21:42 +0000
Message-ID: <25808.c302939729@nixpkgs.nixlore.dev>
In-Reply-To: <25808@nixpkgs.nixlore.dev>
References: <25808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25808#issuecomment-302939729
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Do you require the SMT support in maude?  Otherwise we can just add `--with-cvc4=no` to maude's configure flags.
