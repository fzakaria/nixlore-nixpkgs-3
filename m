From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat3: init at 3.10
Date: Wed, 07 Dec 2016 11:07:33 +0000
Message-ID: <20826.c265419954@nixpkgs.nixlore.dev>
In-Reply-To: <20826@nixpkgs.nixlore.dev>
References: <20826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20826#issuecomment-265419954
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 thanks for digging that up. Looks like it's probably best to keep hashcat2 around until OpenCL on NixOS is more portable.

@joachifm looks like hashcat 3.20 has been released in the meantime, and the URL `https://hashcat.net/files/hashcat-3.10.tar.gz` now redirects back to the website homepage. I'll update it to the new download URL, `https://hashcat.net/files_legacy/hashcat-3.10.tar.gz`.
