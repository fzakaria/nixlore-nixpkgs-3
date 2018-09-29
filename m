From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Sat, 29 Sep 2018 09:35:18 +0000
Message-ID: <36947.c425631513@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-425631513
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be possible, but not nice, and we might just forget to upload it for a very long time.  18.09 certainly won't contain this at release time (days away), but I think it might be possible to pick it later, as update of bootstrapping tools should be very non-intrusive (it's mainly a mass rebuild).
