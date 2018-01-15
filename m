From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice crashes when trying to open or save file
Date: Mon, 15 Jan 2018 13:28:25 +0000
Message-ID: <13452.c357682810@nixpkgs.nixlore.dev>
In-Reply-To: <13452@nixpkgs.nixlore.dev>
References: <13452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13452#issuecomment-357682810
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I filed a bug re this on the libreoffice tracker. Was advised to use this command, which works for me on unstable (which still has the bug for others and not just me I hope):

@bburdette Do you think it might make sense to wrap libreoffice so it’s always executed with this environment variable? Or could this break the settings of some users?
