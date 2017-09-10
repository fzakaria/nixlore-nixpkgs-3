From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ctypes.util.find_library() is broken on Python 3.4, 3.5
Date: Sun, 10 Sep 2017 10:48:05 +0000
Message-ID: <29154.c328334666@nixpkgs.nixlore.dev>
In-Reply-To: <29154@nixpkgs.nixlore.dev>
References: <29154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29154#issuecomment-328334666
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried adding LD_LIBRARY_PATH to the cffi derivation, to no avail.

Also, reverting commit e960eb0bf579b1e5afc58a207539d46bf21b7416 does not change the test failures in cffi. My revert was on top of fbe46c7a2419.
