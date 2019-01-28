From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuneiform broken on aarch64-linux due to incomplete RUNPATH
Date: Mon, 28 Jan 2019 16:38:04 +0000
Message-ID: <54793.c458204722@nixpkgs.nixlore.dev>
In-Reply-To: <54793@nixpkgs.nixlore.dev>
References: <54793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54793#issuecomment-458204722
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, don't we add "$out/lib" ro RPATH by default??
