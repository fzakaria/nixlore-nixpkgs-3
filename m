From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudfoundry-cli: fix build on multiple platforms, notably darwin. also bump -> 6.41.0
Date: Thu, 20 Dec 2018 10:21:02 +0000
Message-ID: <52519.c448947045@nixpkgs.nixlore.dev>
In-Reply-To: <52519@nixpkgs.nixlore.dev>
References: <52519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52519#issuecomment-448947045
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize I've inadvertently tried to reinvent the `meta.platforms = ` mechanism here using the `disabled = ` attribute - am pushing a better version...
