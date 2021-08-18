From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The generated wpa_supplicant.conf should not be world-readable
Date: Wed, 18 Aug 2021 08:27:43 +0000
Message-ID: <87829.c900923463@nixpkgs.nixlore.dev>
In-Reply-To: <87829@nixpkgs.nixlore.dev>
References: <87829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87829#issuecomment-900923463
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this works fine for pskRaw, but we'll likely run into escaping issues for the plaintext psk. I'm not sure how to deal with this.

Using sed and avoiding empty variable expansion should be pretty safe.
