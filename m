From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sourceRoot` requires specifing the base directory?
Date: Fri, 03 Nov 2017 04:53:11 +0000
Message-ID: <31172.c341622350@nixpkgs.nixlore.dev>
In-Reply-To: <31172@nixpkgs.nixlore.dev>
References: <31172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31172#issuecomment-341622350
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any real need for `source` to be there at all? I just don't see why everything under `src` doesn't land directly in `/tmp/something-something-build-directory/`, and default `sourceRoot` isn't `.`.
