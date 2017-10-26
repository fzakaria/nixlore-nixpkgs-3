From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg321: add pkg option to set libao default audio driver
Date: Thu, 26 Oct 2017 14:11:18 +0000
Message-ID: <30812.c339678945@nixpkgs.nixlore.dev>
In-Reply-To: <30812@nixpkgs.nixlore.dev>
References: <30812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30812#issuecomment-339678945
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it works because `toString [] == ""`, I think this list concatenation is more explicit and nicer :-)

Rebased to master in 948934864dbf063e742456aa079aa65c0cd7321b. Many thanks!
