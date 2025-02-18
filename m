From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Apache Guacamole
Date: Tue, 18 Feb 2025 07:18:17 +0000
Message-ID: <17879.c2664800033@nixpkgs.nixlore.dev>
In-Reply-To: <17879@nixpkgs.nixlore.dev>
References: <17879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17879#issuecomment-2664800033
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a problem with sound/file sharing tried version 1.5.3, 1.5.5. does someone knows what's going on?
> 
> ```
> Cannot create static channel "rdpdr": failed to load "guac-common-svc" plugin for FreeRDP.
> WARNING:        Cannot create static channel "rdpdr": failed to load "guac-common-svc" plugin for FreeRDP.
> WARNING:        Support for the RDPDR channel (device redirection) could not be loaded. Drive redirection and printing will not work. Sound MAY not work.
> WARNING:        Cannot create static channel "rdpsnd": failed to load "guac-common-svc" plugin for FreeRDP.
> WARNING:        Support for the RDPSND channel (audio output) could not be loaded. Sound will not work. Drive redirection and printing MAY not work.
> Support for the RDPDR channel (device redirection) could not be loaded. Drive redirection and printing will not work. Sound MAY not work.
> Cannot create static channel "rdpsnd": failed to load "guac-common-svc" plugin for FreeRDP.
> Support for the RDPSND channel (audio output) could not be loaded. Sound will not work. Drive redirection and printing MAY not work.
> ```
> 
> this is what i have in journalctl --unit=guacamole-server.service apparently there's freerdp2 shared libraries in guacd, so idk :\

Related: #322911
