From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opening libreoffice writer's open dialog causes an immediate quit of the application
Date: Tue, 03 Sep 2013 01:29:12 +0000
Message-ID: <759.c23685264@nixpkgs.nixlore.dev>
In-Reply-To: <759@nixpkgs.nixlore.dev>
References: <759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/759#issuecomment-23685264
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried with a clean .kde and .kde4. The behavior was the same.

LibreOffice can be configured to use KDE or LIbreOffice dialogs. (See Settings -> General). Mine is configured to not use LibreOffice dialogs. Which, IIRC, is the default. Configuring LibreOffice to use LibreOffice dialogs does provide a working solution. However, that's just a workaround. The original issue is still present.
