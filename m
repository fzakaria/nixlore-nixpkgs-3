From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kproperty,kreport,kexi: 3.1.0 -> 3.2.0
Date: Fri, 26 Apr 2019 05:33:00 +0000
Message-ID: <60050.c486931544@nixpkgs.nixlore.dev>
In-Reply-To: <60050@nixpkgs.nixlore.dev>
References: <60050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60050#issuecomment-486931544
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still failing, even after the other upgrade :P

```
  Could not find a configuration file for package "KReport" that is
  compatible with requested version "3.1.91".

  The following configuration files were considered but not accepted:

    /nix/store/jaz8ph7hl24v7gsl8gvdqnavkzram7h1-kreport-3.1.0/lib/cmake/KReport3/KReportConfig.cmake, version: 3.1.0



CMake Error at CMakeLists.txt:179 (find_package):
  Could not find a configuration file for package "KPropertyWidgets" that is
  compatible with requested version "3.1.91".

  The following configuration files were considered but not accepted:

    /nix/store/j0l85n15kpj3dgdq9l6jpw5bm6zc60qi-kproperty-3.1.0/lib/cmake/KPropertyWidgets3/KPropertyWidgetsConfig.cmake, version: 3.1.0                                                                                                      
```
