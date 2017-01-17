From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc darwin broken on hydra
Date: Tue, 17 Jan 2017 09:50:12 +0000
Message-ID: <21936.c273070917@nixpkgs.nixlore.dev>
In-Reply-To: <21936@nixpkgs.nixlore.dev>
References: <21936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21936#issuecomment-273070917
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't find any issue upstream other than https://github.com/rust-lang/rust/pull/28437 (which doesn't seem relevant to us). Pushing a fix that disables this test on darwin in a minute.
