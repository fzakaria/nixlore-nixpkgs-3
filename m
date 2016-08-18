From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unar: init at 1.10.1
Date: Thu, 18 Aug 2016 21:54:27 +0000
Message-ID: <17830.c240869206@nixpkgs.nixlore.dev>
In-Reply-To: <17830@nixpkgs.nixlore.dev>
References: <17830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17830#issuecomment-240869206
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost forgot to mention I've originally omitted zlib, OpenSSL and ICU (that were mentioned in https://unarchiver.c3.cx/commandline) since I'm only interested in the .rar extraction facilities as requested in https://github.com/NixOS/nixpkgs/issues/16868.

Now, I'm thinking parsing a unicode comment, hashing an md5 or dealing with non-standard rars might be required after all. So, they're in :)
