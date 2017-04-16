From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.22.1 -> 0.23.0
Date: Sun, 16 Apr 2017 06:16:02 +0000
Message-ID: <24939.c294335955@nixpkgs.nixlore.dev>
In-Reply-To: <24939@nixpkgs.nixlore.dev>
References: <24939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24939#issuecomment-294335955
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe simply disable the MacOS port? i.e. set the `platforms` attribute to `platforms.linux`.
