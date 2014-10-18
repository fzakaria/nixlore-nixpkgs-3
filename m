From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.4.6 -> 2.6.1
Date: Sat, 18 Oct 2014 08:27:58 +0000
Message-ID: <4544.c59603428@nixpkgs.nixlore.dev>
In-Reply-To: <4544@nixpkgs.nixlore.dev>
References: <4544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4544#issuecomment-59603428
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should include the numbers `3.0` and `4.0` in the package name, as those are the pkgconfig module versions. IMHO, what really matters (and what is actually mentioned inside the pkgconfig files) is the underlying `webkitgtk` version which is 2.4.* or 2.6.* .
In the end, considering what @iyzsong has just explained, we have:
- `webkitgtk` points to the last version that supports gtk3, that is 2.6.1
- `webkitgtk2` points to the last version that supports gtk2, that is 2.4.6

Do we agree on this ?
