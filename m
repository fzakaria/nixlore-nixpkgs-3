From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP in initrd
Date: Fri, 12 Jan 2024 01:36:27 +0000
Message-ID: <63941.c1888272233@nixpkgs.nixlore.dev>
In-Reply-To: <63941@nixpkgs.nixlore.dev>
References: <63941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63941#issuecomment-1888272233
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran across this as well. It seems like NetworkManager sees the already-existing connection left over from the initrd and creates a "Manual" entry for it that loses its DNS configuration.
