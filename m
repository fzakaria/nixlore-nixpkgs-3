From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: remove 4.7
Date: Tue, 25 Oct 2016 17:56:23 +0000
Message-ID: <19841.c256110793@nixpkgs.nixlore.dev>
In-Reply-To: <19841@nixpkgs.nixlore.dev>
References: <19841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19841#issuecomment-256110793
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When people explicitly override the kernel branch, IMHO they should count on it disappearing when EOLd. (Upstream [clearly announces](https://www.kernel.org/category/releases.html) minimal support time for each branch.)
