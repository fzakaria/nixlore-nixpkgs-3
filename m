From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] package Citrix Receiver 13.1
Date: Sun, 08 Nov 2015 23:41:49 +0000
Message-ID: <8458.c154887076@nixpkgs.nixlore.dev>
In-Reply-To: <8458@nixpkgs.nixlore.dev>
References: <8458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8458#issuecomment-154887076
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, `force32bit` was a leftover from the citrix versions 13.1 and under which were not purely 64bit. I've removed it.

I have to use `sed` and not `substituteInPlace` because I only want to replace certain occurrences of the expressions (matching beginning of line) and not others.
