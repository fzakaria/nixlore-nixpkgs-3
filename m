From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed unmounting /home when RedShift is enabled
Date: Sat, 11 Feb 2017 00:33:34 +0000
Message-ID: <22633.c279103603@nixpkgs.nixlore.dev>
In-Reply-To: <22633@nixpkgs.nixlore.dev>
References: <22633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22633#issuecomment-279103603
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue. I don't really know if it was (indirectly) caused by redshift, which I still used, but the error is gone for me. Anyway yes, it should be safe to ignore: the directories will be unmounted anyway during the shutdown process. This bug is known and it has been reported upstream: here's the issue https://github.com/systemd/systemd/issues/867
