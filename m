From: "photm5" <photm5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybitmessage: 0.4.4 -> 0.6.2
Date: Wed, 19 Jul 2017 19:45:50 +0000
Message-ID: <26616.c316495911@nixpkgs.nixlore.dev>
In-Reply-To: <26616@nixpkgs.nixlore.dev>
References: <26616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26616#issuecomment-316495911
X-GitHub-Login: photm5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patching the source to hardcode paths to libraries has preference over
> setting `LD_LIBRARY_PATH`.

I did actually try that first, but gave up after some frustration because
I didn't manage to get it working.  If you think it is important enough
for you (or anyone else who wants to spend their time doing that) to
try it yourself, look at `src/depends.py` (function `check_openssl`)
and `src/pyelliptic/openssl.py`.

@FRidh I think it's done :)
