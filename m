From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] singularity: 2.6.0 -> 3.0.1
Date: Thu, 10 Jan 2019 05:23:24 +0000
Message-ID: <50939.c452974688@nixpkgs.nixlore.dev>
In-Reply-To: <50939@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939#issuecomment-452974688
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It really didn't fit the go package builder as the install tree layout is not a standard gopkg install tree. I have instead removed references to go in the fixup stage.
