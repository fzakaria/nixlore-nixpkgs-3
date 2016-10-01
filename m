From: "afranchuk" <afranchuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreswan: ignore sign-compare errors
Date: Sat, 01 Oct 2016 17:06:47 +0000
Message-ID: <19129.c250923897@nixpkgs.nixlore.dev>
In-Reply-To: <19129@nixpkgs.nixlore.dev>
References: <19129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19129#issuecomment-250923897
X-GitHub-Login: afranchuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libreswan folks seem to know of the issue (according to https://github.com/libreswan/libreswan/issues/36, halfway down the page or so), and have tried to fix it. But their recommendation is just to disable the warning. So this change, at least for now, seems appropriate.
