From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: Add QT_QPA_PLATFORM_PLUGIN_PATH
Date: Fri, 29 Dec 2017 13:39:30 +0000
Message-ID: <33146.c354447119@nixpkgs.nixlore.dev>
In-Reply-To: <33146@nixpkgs.nixlore.dev>
References: <33146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33146#issuecomment-354447119
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Grepping for QT_QPA_PLATFORM_PLUGIN_PATH in nixpkgs suggests a couple other packages doing this as well.

Please don't do this; the result will be an application that may work under some desktop environments but not others.

> Clearly there's something else wrong.

To begin with: What version of NixOS are you running? What version of Qt is installed in your system profile? What version of Qt is installed in your user profile?
