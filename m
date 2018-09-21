From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Fri, 21 Sep 2018 05:28:21 +0000
Message-ID: <37703.c423417556@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-423417556
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does setting `SAL_USE_VCLPLUGIN` to `gtk` or `kde` give you both fonts and normal CPU usage? If it doesn't help, could you try to set `OOO_FORCE_DESKTOP` to `none` but `SAL_USE_VCLPLUGIN` to `gtk` or something like that.
