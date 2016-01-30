From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: External usb mounted only in ro
Date: Sat, 30 Jan 2016 23:20:50 +0000
Message-ID: <12705.c177328680@nixpkgs.nixlore.dev>
In-Reply-To: <12705@nixpkgs.nixlore.dev>
References: <12705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12705#issuecomment-177328680
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check `dmesg` just in case, you may have corrupted filesystem, in which case it's sometimes mounted RO automatically (varies for different filesystems).
