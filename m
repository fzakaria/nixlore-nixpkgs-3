From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxPython build fails on staging
Date: Mon, 18 Mar 2019 01:53:50 +0000
Message-ID: <54865.c473742028@nixpkgs.nixlore.dev>
In-Reply-To: <54865@nixpkgs.nixlore.dev>
References: <54865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54865#issuecomment-473742028
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On MacOS, this failure happens a bit differently, with a failure to find `<Carbon/Carbon.h>` instead of `gtk/gtk.h`.
