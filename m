From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Abiword 3.0.2
Date: Thu, 03 Aug 2017 07:47:05 +0000
Message-ID: <26015.c319894864@nixpkgs.nixlore.dev>
In-Reply-To: <26015@nixpkgs.nixlore.dev>
References: <26015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26015#issuecomment-319894864
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The working area has been turning black or flickering for a long time for me. I think I first noticed it on 3.0 back when I was still running Arch. I can definitely see it on NixOS with 3.0.1.

Edit: The flickering might be a [different bug](https://bugzilla.abisource.com/show_bug.cgi?id=13791) than the [black screen](https://bugzilla.abisource.com/show_bug.cgi?id=13815), the latter is apparently fixed in 3.0.2.
