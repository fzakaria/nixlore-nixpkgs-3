From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modprobe: wrap all of kmod
Date: Tue, 06 Jan 2015 13:45:50 +0000
Message-ID: <5593.c68866488@nixpkgs.nixlore.dev>
In-Reply-To: <5593@nixpkgs.nixlore.dev>
References: <5593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5593#issuecomment-68866488
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now this also wraps all kmod binaries. Should fix things that call e.g. `modinfo` internally.
