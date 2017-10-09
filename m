From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5.systemsettings can't load: kcm_splashscreen, kcm_desktoptheme, kcm_lookandfeel
Date: Mon, 09 Oct 2017 17:57:11 +0000
Message-ID: <27050.c335235950@nixpkgs.nixlore.dev>
In-Reply-To: <27050@nixpkgs.nixlore.dev>
References: <27050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27050#issuecomment-335235950
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's what "Audio and Video" looks like. Is the pane supposed to be blank?

No, it shouldn't be, and I do see the same thing. It seems that at some point we stopped installing the Phonon Qt 5 backend and started installing the Qt 4 Phonon backend.
