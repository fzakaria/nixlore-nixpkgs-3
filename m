From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgbobrus: init at 2017-08-29
Date: Fri, 01 Sep 2017 11:30:09 +0000
Message-ID: <28819.c326557694@nixpkgs.nixlore.dev>
In-Reply-To: <28819@nixpkgs.nixlore.dev>
References: <28819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28819#issuecomment-326557694
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution is to add a `Cargo.lock`. Either ask the project to do so or run `cargo update` in the project and add the Cargo.lock as a patch to the project. Otherwise we can not build this project reproducible.
