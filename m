From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtox on master missing 99% of in-application icons
Date: Fri, 10 Jul 2015 22:52:15 +0000
Message-ID: <8648.c120545947@nixpkgs.nixlore.dev>
In-Reply-To: <8648@nixpkgs.nixlore.dev>
References: <8648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8648#issuecomment-120545947
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what this has to do with Qt 5? If it's under `kde4`, it should be a Qt 4 application.

General comments: Qt doesn't have an "icon theme" concept like GTK does. Icons are loaded by application-specific means. Setting those variables would help if qtox respects them. Note that KDE does provide the "icon theme" abstraction. You'll probably have to poke at the source code to see how qtox gets its icons.
