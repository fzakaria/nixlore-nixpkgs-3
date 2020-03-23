From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.12.0
Date: Mon, 23 Mar 2020 20:29:49 +0000
Message-ID: <83239.r379797791@nixpkgs.nixlore.dev>
In-Reply-To: <83239@nixpkgs.nixlore.dev>
References: <83239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83239#pullrequestreview-379797791
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* diff LGTM
* matrix-synapse tests are passing
* there's no big API change (no removal) [between Twisted 19.10.0 and 20.3.0][twisted-news] so it shouldn't break other packages

This would need to be backported to release-20.03 and release-19.09 as this is a security update.

[twisted-news]: https://github.com/twisted/twisted/blob/trunk/NEWS.rst#twisted-2030-2020-03-13

Reviewed-by: pacien <pacien@users.noreply.github.com>
