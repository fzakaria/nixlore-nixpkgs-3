From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Fri, 21 Jul 2017 18:19:14 +0000
Message-ID: <27536.c317075481@nixpkgs.nixlore.dev>
In-Reply-To: <27536@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#issuecomment-317075481
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Ok, back to the weird LTO error now.~~ Fixed. `-lto_library` was not being properly filtered out.
