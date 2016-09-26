From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gazebo still generate wrong cmake file
Date: Mon, 26 Sep 2016 22:55:36 +0000
Message-ID: <18978.c249721415@nixpkgs.nixlore.dev>
In-Reply-To: <18978@nixpkgs.nixlore.dev>
References: <18978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18978#issuecomment-249721415
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks again :)

```
cmakeFlags=["-DCMAKE_INSTALL_LIBDIR=lib"];
```

This worked (the previous cmake error is solved), but still the include dir is wrong.
I did `CMAKE_INSTALL_INCLUDEDIR=include` and this time it got solved. Tomorrow I'll pull request, thanks!
