From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "firefox-esr: 52.5.0esr -> 52.5.1esr"
Date: Thu, 07 Dec 2017 23:48:22 +0000
Message-ID: <32418.c350130071@nixpkgs.nixlore.dev>
In-Reply-To: <32418@nixpkgs.nixlore.dev>
References: <32418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32418#issuecomment-350130071
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My hydra builds Firefox often (when I test mass rebuilding changes), and so far it (including `firefox-unwrapped`) had never started and then failed to build. I do not know why anyone would want to revert a Firefox update (except the upgrade to 57 because it breaks a lot of plugins, but `firefox-esr` is the fallback).
