From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.03 minimal fails fresh install (systemd-boot-builder)
Date: Mon, 23 Apr 2018 23:16:32 +0000
Message-ID: <38477.c383752106@nixpkgs.nixlore.dev>
In-Reply-To: <38477@nixpkgs.nixlore.dev>
References: <38477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38477#issuecomment-383752106
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I was unable to boot using the aforelinked efibootmgr workaround on a 2018 Lenovo X1 Yoga. I had a pre-existing Linux boot entry, which I removed, but the new entry that I added did not appear as a startup option.
