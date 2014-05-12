From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uzbl doesn't work out of the box
Date: Mon, 12 May 2014 08:26:16 +0000
Message-ID: <2332.c42806907@nixpkgs.nixlore.dev>
In-Reply-To: <2332@nixpkgs.nixlore.dev>
References: <2332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2332#issuecomment-42806907
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok it's indeed reproducible with `$ XDG_DATA_DIRS= uzbl-browser`. It works here probably because XDG_DATA_DIRS from the system already has some gsettings etc.. Working on that.
