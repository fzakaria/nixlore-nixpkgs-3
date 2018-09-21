From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Fri, 21 Sep 2018 13:57:27 +0000
Message-ID: <37703.c423539884@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-423539884
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system, `SAL_USE_VCLPLUGIN=kde` seems to do nothing (it behaves the same as not setting `SAL_USE_VCLPLUGIN`).
`SAL_USE_VCLPLUGIN=gtk` changes to a different and usable theme, but the 100% CPU usage remains.
`SAL_USE_VCLPLUGIN=gen` changes to a different but unusable/ugly theme. The 100% CPU usage disappears.
`OOO_FORCE_DESKTOP=none`, with or without setting `SAL_USE_VCLPLUGIN` apparently has no effect either on the theme or on the CPU usage.

BTW, this issue is 100% reproducible for me. The 100% CPU usage begins immediately after starting libreoffice.
