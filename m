From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5.5 qtmultimedia has missing plugins (gstreamer)
Date: Mon, 09 Nov 2015 09:43:46 +0000
Message-ID: <10879.c155011883@nixpkgs.nixlore.dev>
In-Reply-To: <10879@nixpkgs.nixlore.dev>
References: <10879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10879#issuecomment-155011883
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doh! Thanks! :-)

Passing "GST_VERSION=1.0" to qmake fixes it. Will send PR soon.
