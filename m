From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ati_drivers_x11: patch for kernel 4.7+
Date: Tue, 25 Oct 2016 23:16:26 +0000
Message-ID: <19810.c256206633@nixpkgs.nixlore.dev>
In-Reply-To: <19810@nixpkgs.nixlore.dev>
References: <19810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19810#issuecomment-256206633
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think kernel 4.8, 4.9, etc. will maintain the same API changes that broken with the 4.7 release, though, no?  We are doing `versionAtLeast`, after all.  :)  (The thing that might make this invalid would be a new `ati-drivers` release.)

That said, I haven't tested with kernel 4.8.  I can do that if you'd like before merging.
