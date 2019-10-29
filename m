From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Staging next
Date: Tue, 29 Oct 2019 20:01:10 +0000
Message-ID: <72224.c547603936@nixpkgs.nixlore.dev>
In-Reply-To: <72224@nixpkgs.nixlore.dev>
References: <72224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72224#issuecomment-547603936
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears they don't build with gtk-doc in homebrew https://github.com/Homebrew/linuxbrew-core/blob/master/Formula/gtk+3.rb, though blame on github isn't working so I can't be sure when it was introduced. Not sure I can fix it so I'll probably pr just having it for linux.
