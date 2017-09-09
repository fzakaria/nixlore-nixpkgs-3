From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ctypes.util.find_library() is broken on Python 3.4, 3.5
Date: Sat, 09 Sep 2017 21:23:39 +0000
Message-ID: <29154.c328304333@nixpkgs.nixlore.dev>
In-Reply-To: <29154@nixpkgs.nixlore.dev>
References: <29154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29154#issuecomment-328304333
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 See result from `python3` above (Python 3.6 works okay). Hardcoding this is impossible as `find_library()` should resolve libraries from `LD_LIBRARY_PATH` and other sources (if I understand correctly).
