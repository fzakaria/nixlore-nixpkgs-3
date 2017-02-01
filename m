From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: subdirs.el isn't being loaded properly from load-path
Date: Wed, 01 Feb 2017 09:30:54 +0000
Message-ID: <18146.c276611532@nixpkgs.nixlore.dev>
In-Reply-To: <18146@nixpkgs.nixlore.dev>
References: <18146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18146#issuecomment-276611532
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was ```-Q```.
