From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ctypes.util.find_library() is broken on Python 3.4, 3.5
Date: Mon, 11 Sep 2017 12:05:21 +0000
Message-ID: <29154.c328508719@nixpkgs.nixlore.dev>
In-Reply-To: <29154@nixpkgs.nixlore.dev>
References: <29154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29154#issuecomment-328508719
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @FRidh reverting that commit does fix cffi on 3.4 but it does not fix cffi on 3.5
