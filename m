From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tailscale: init at 0.97-0 [backport 19.09]
Date: Wed, 18 Mar 2020 08:15:39 +0000
Message-ID: <82831.r376641407@nixpkgs.nixlore.dev>
In-Reply-To: <82831@nixpkgs.nixlore.dev>
References: <82831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82831#pullrequestreview-376641407
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks reasonable. The rebuild is unfortunate, but seems harmless as `GOSUMDB` doesn't exist in Go 1.12[[1]](#ref).

## References

1. <a name="ref"></a> [Go 1.13 Release Notes, Modules Environment Variables](https://golang.org/doc/go1.13#modules)

Reviewed-by: sugar700 <sugar700@users.noreply.github.com>
