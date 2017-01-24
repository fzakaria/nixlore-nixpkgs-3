From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages
Date: Tue, 24 Jan 2017 10:48:48 +0000
Message-ID: <11501.c274769928@nixpkgs.nixlore.dev>
In-Reply-To: <11501@nixpkgs.nixlore.dev>
References: <11501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11501#issuecomment-274769928
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch: no, it won't. And most people don't want them, so I think it's good to have them separately. You can e.g. set `environment.extraOutputsToInstall = [ "devdoc" ];`; that will get you also `gtk-doc`, for example.
