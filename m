From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Mon, 02 Apr 2018 14:14:53 +0000
Message-ID: <38149.c377938309@nixpkgs.nixlore.dev>
In-Reply-To: <38149@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#issuecomment-377938309
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the following error when building `webkitgtk`:

```
CMake Error in Source/WebCore/CMakeLists.txt:
  Found relative path while evaluating include directories of "WebCore":

    "lib/gstreamer-1.0/include"


```
