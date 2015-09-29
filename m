From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Tue, 29 Sep 2015 16:08:01 +0000
Message-ID: <8332.c144106027@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-144106027
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, after upgrading wpa_supplicant didn't help, downgrading it to v2.3 did help (without relying on networkmanager for the time being)
i'm going to look through the wpa_supplicant changes between 2.3 and 2.4, but the 127k lines (`git diff hostap_2_3..hostap_2_4 | wc -l`) are not very inviting.
