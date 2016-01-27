From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: support sha512
Date: Wed, 27 Jan 2016 16:35:43 +0000
Message-ID: <12645.c175731531@nixpkgs.nixlore.dev>
In-Reply-To: <12645@nixpkgs.nixlore.dev>
References: <12645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12645#issuecomment-175731531
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK evaluation does require some sort of connection to the daemon so that the .drv files can get written and for copying local paths (like `./foo.patch`) to the store.
