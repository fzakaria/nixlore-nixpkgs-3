From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl fails with "curl: (7) Failed to connect to ... port 80: Connection refused"
Date: Tue, 28 Apr 2015 09:39:22 +0000
Message-ID: <7586.c96989923@nixpkgs.nixlore.dev>
In-Reply-To: <7586@nixpkgs.nixlore.dev>
References: <7586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7586#issuecomment-96989923
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more interessting thing is that `curl --user-agent 'Mozilla/5.0' -O http://www.linuxfromscratch.org/patches/blfs/svn/pycairo-1.10.0-waf_unpack-1.patch` works as user root but not as a regular user. Both use the same version under `/run/current-system/sw/bin/curl`.
