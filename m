From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update io.js
Date: Wed, 20 May 2015 11:46:25 +0000
Message-ID: <7907.c103855239@nixpkgs.nixlore.dev>
In-Reply-To: <7907@nixpkgs.nixlore.dev>
References: <7907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7907#issuecomment-103855239
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build seems to fail, because a ssl version compatible with openssl 1.0.2a is expected (see https://github.com/nodejs/io.js/issues/1622). I see two options: 1) Wait until this version is packaged 2) use the bundled version by removing `--shared-openssl`.
