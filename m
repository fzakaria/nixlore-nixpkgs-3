From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookworm: unstabled-2018-11-19 -> 1.1.1
Date: Sun, 07 Apr 2019 23:41:05 +0000
Message-ID: <59139.c480643029@nixpkgs.nixlore.dev>
In-Reply-To: <59139@nixpkgs.nixlore.dev>
References: <59139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59139#issuecomment-480643029
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now using cmake, sorry. There's no more meson.build file around either.

On April 8, 2019 1:38:18 AM GMT+02:00, worldofpeace <notifications@github.com> wrote:
>worldofpeace commented on this pull request.
>
>
>
>>    };
>
>   nativeBuildInputs = [
>     bash
>     gobject-introspection
>     libxml2
>-    meson
>+    cmake
>
>Now using meson?
