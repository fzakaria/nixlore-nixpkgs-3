From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated gmic to the latest version
Date: Thu, 22 Sep 2016 08:21:46 +0000
Message-ID: <18832.c248840548@nixpkgs.nixlore.dev>
In-Reply-To: <18832@nixpkgs.nixlore.dev>
References: <18832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18832#issuecomment-248840548
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

G’MIC latest version appears to be 1.7.7 (https://discuss.pixls.us/t/release-of-gmic-1-7-7/2302).

It builds and runs fine on darwin. You may change the `meta.platforms` attribute to `platforms.unix`.

CONTRIBUTING.md suggests that your commit message should be: “gmic: 1.7.4 -> 1.7.6”
