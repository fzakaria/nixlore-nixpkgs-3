From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchShebangs doesn't patch files with dos newlines
Date: Tue, 31 Jul 2018 18:44:04 +0000
Message-ID: <8317.c409326740@nixpkgs.nixlore.dev>
In-Reply-To: <8317@nixpkgs.nixlore.dev>
References: <8317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8317#issuecomment-409326740
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an example of a package that has dos newlines? I am surprised that sed + grep aren't handling these correctly.
