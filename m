From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyo3-pack: 0.3.8 -> 0.5.0
Date: Tue, 19 Feb 2019 13:43:23 +0000
Message-ID: <56032.c465132488@nixpkgs.nixlore.dev>
In-Reply-To: <56032@nixpkgs.nixlore.dev>
References: <56032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56032#issuecomment-465132488
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am afraid I don't know how to debug that failure on Darwin. The [diff](https://github.com/PyO3/pyo3-pack/compare/v0.3.8...v0.5.0) between v0.3.8 and v0.5.0 doesn't show anything in particular regarding dynamically linking dependent crates.
