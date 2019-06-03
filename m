From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p11-kit does not pass check on macOS
Date: Mon, 03 Jun 2019 16:30:01 +0000
Message-ID: <62614.c498330017@nixpkgs.nixlore.dev>
In-Reply-To: <62614@nixpkgs.nixlore.dev>
References: <62614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62614#issuecomment-498330017
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A pr just setting `doCheck = !stdenv.isDarwin` would definitely be okay!
