From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add further targets to rustc?
Date: Wed, 25 Mar 2020 10:03:40 +0000
Message-ID: <70238.c603751467@nixpkgs.nixlore.dev>
In-Reply-To: <70238@nixpkgs.nixlore.dev>
References: <70238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-603751467
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I just added a musl/wasm32 rustc to naersk: https://github.com/nmattia/naersk/pull/97
One of the [next steps](https://github.com/nmattia/naersk/issues/92) is to make it configurable.

EDIT: and same here, more flexibility in nixpkgs directly would be great.
