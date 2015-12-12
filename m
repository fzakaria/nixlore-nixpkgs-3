From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] acme service: letsencrypt cert auto-renewal with simp_le
Date: Sat, 12 Dec 2015 12:30:36 +0000
Message-ID: <11506.c164145827@nixpkgs.nixlore.dev>
In-Reply-To: <11506@nixpkgs.nixlore.dev>
References: <11506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11506#issuecomment-164145827
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz I quite like your hack, nice!

One little thing (see my comment above): do we want `renewIntervals` and `validMins` to be different for every domain? I can't imagine any use case for this, and to simplify changing them for user we may want to move them to the top-level `security.acme`.
