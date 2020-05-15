From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox: Use python3 instead of python2
Date: Fri, 15 May 2020 18:34:24 +0000
Message-ID: <87846.c629414441@nixpkgs.nixlore.dev>
In-Reply-To: <87846@nixpkgs.nixlore.dev>
References: <87846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87846#issuecomment-629414441
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream PR https://github.com/Mikachu/openbox/pull/9

> , I think it'll be best to download that patch from Arch and put in openbox/py3.patch and add it as ./py3.patch.

Please use `fetchpatch`.
