From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Tue, 12 Jul 2016 13:31:51 +0000
Message-ID: <16752.c232047864@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232047864
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phunehehe: I've started android-studio before, a couple of weeks ago. I obviously didn't get very far because that version fails do install the SDK due to the read-only Nix store. But I think that version was using openjdk... I think I remember a warning in android-studio exactly about that ("expect issues with openjdk, better use oracklejdk" or something like that). Maybe it simply remembered the previous JDK path?
