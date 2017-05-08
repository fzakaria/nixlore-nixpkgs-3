From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nbstripout: init at 0.3.0
Date: Mon, 08 May 2017 11:04:04 +0000
Message-ID: <25609.c299837901@nixpkgs.nixlore.dev>
In-Reply-To: <25609@nixpkgs.nixlore.dev>
References: <25609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25609#issuecomment-299837901
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok! It's not needed run-time, only in the unit tests. So I wrap the test running into a script with paths to mercurial and git given? That way, they aren't installed for runtime environment unnecessarily because the installed `nbstripout` script doesn't refer to them?
