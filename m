From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/acme: switch to lego and support DNS challenge
Date: Fri, 28 Jun 2019 23:06:29 +0000
Message-ID: <63613.c506901380@nixpkgs.nixlore.dev>
In-Reply-To: <63613@nixpkgs.nixlore.dev>
References: <63613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63613#issuecomment-506901380
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have listed some of the breaking changes in the initial post. Some of them might be fixable, but this needs work. If there is no way to make it compatible, I would suggest using lego only for installations with a recent stateVersion.
