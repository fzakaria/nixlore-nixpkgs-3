From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libs: make splitString also split last separator
Date: Mon, 20 Mar 2017 15:05:41 +0000
Message-ID: <23851.c287787889@nixpkgs.nixlore.dev>
In-Reply-To: <23851@nixpkgs.nixlore.dev>
References: <23851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23851#issuecomment-287787889
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@butterflya I'm not sure of what you're complaining about. Do you mean that you want to change the semantic so that `strings.splitString "." "a..b"` returns `["a" ".b"]`?
