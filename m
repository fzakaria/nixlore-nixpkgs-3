From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update libmemcached osx sha256 hash
Date: Thu, 05 May 2016 17:55:00 +0000
Message-ID: <15231.c217225853@nixpkgs.nixlore.dev>
In-Reply-To: <15231@nixpkgs.nixlore.dev>
References: <15231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15231#issuecomment-217225853
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know what could have caused the hash to change? Checksums become a little pointless if we just update them blindly whenever they change unexpectedly.

If you can't figure out why the hash changed, please verify that the new source file does not contain anything obviously malicious or suspect.
