From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtox on master missing 99% of in-application icons
Date: Fri, 10 Jul 2015 23:08:39 +0000
Message-ID: <8648.c120548046@nixpkgs.nixlore.dev>
In-Reply-To: <8648@nixpkgs.nixlore.dev>
References: <8648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8648#issuecomment-120548046
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks very much like they are trying to use embedded resources, but the [syntax](http://doc.qt.io/qt-4.8/resources.html) is wrong.
