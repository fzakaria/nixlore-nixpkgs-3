From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable GeoIP2 within Matomo
Date: Mon, 15 Jul 2019 03:55:04 +0000
Message-ID: <64759.c511267464@nixpkgs.nixlore.dev>
In-Reply-To: <64759@nixpkgs.nixlore.dev>
References: <64759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64759#issuecomment-511267464
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some poking around, and it looks like `plugins/GeoIp2/LocationProvider/GeoIp2.php` needs to be patched to point outside the store.
