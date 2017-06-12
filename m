From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: add imagePreviewSupport option and make previews work out of the box
Date: Mon, 12 Jun 2017 21:38:04 +0000
Message-ID: <26453.c307936690@nixpkgs.nixlore.dev>
In-Reply-To: <26453@nixpkgs.nixlore.dev>
References: <26453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26453#issuecomment-307936690
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expressing optional features is a bit clunky atm, to put it midlly, and have poor discoverability, but that's a topic I'm not too keen on rehashing, so if you prefer using this pattern that's fine by me. I just think the defaults are misleading here, by suggesting a combination of param values that causes eval error.
