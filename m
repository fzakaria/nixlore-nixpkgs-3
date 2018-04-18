From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Wed, 18 Apr 2018 14:36:45 +0000
Message-ID: <37703.c382409452@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-382409452
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@castilma is the CPU problem still there without the wrapper?

@enolan I would keep the wrapper because of Java (and in rare circumstances DBus) but drop `SAL_USE_VCLPLUGIN` if it is not needed anymore.
