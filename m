From: "modulistic" <modulistic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opening libreoffice writer's open dialog causes an immediate quit of the application
Date: Tue, 03 Sep 2013 10:31:25 +0000
Message-ID: <759.c23702884@nixpkgs.nixlore.dev>
In-Reply-To: <759@nixpkgs.nixlore.dev>
References: <759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/759#issuecomment-23702884
X-GitHub-Login: modulistic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 3 September 2013 03:29, coreyoconnor notifications@github.com wrote:

> I tried with a clean .kde and .kde4. The behavior was the same.
> 
> LibreOffice can be configured to use KDE or LIbreOffice dialogs. (See
> Settings -> General). Mine is configured to not use LibreOffice dialogs.
> Which, IIRC, is the default. Configuring LibreOffice to use LibreOffice
> dialogs does provide a working solution. However, that's just a workaround.
> The original issue is still present.
> 
> I use slim and i3 and not kdm or kwin but to have some KDE applications
> working I had to add this to my configuration.nix:

desktopManager.kde4.enable = true;

I know what the display manager is, and I know what's expected from a
window manager, but I have not a clear understanding of what is a desktop
manager or a desktop environment. Yet enabling this fixed some problems
with the fonts, file dialogs and also some weird stuff as okular being
unable to open PDF files.

Cheers,
Pablo
