From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 67: libsass-3.5.5: 4 advisories
Date: Wed, 13 Nov 2019 14:10:17 +0000
Message-ID: <60842.c553420143@nixpkgs.nixlore.dev>
In-Reply-To: <60842@nixpkgs.nixlore.dev>
References: <60842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60842#issuecomment-553420143
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-19.09 has libsass-3.6.1 which is not listed as vulnerable in the CVE.

nixos-19.03 still has libsass-3.5.5, but I'm not sure what the support policy is here. Do we keep issues open if they only affect the last release? This would be helpful to know as I'm currently going through the CVE roundup list to try to update the case status, and a lot of them have been fixed in unstable and 19.09.

Upstream has indicated that no further releases for 3.5 series will be made, so we can consider it EOL. If we need to support 19.03 still, libsass would have to be updated to 3.6.x.
