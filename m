From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnome3.20: init at 3.20.0
Date: Fri, 01 Apr 2016 13:01:13 +0000
Message-ID: <14366.c204390008@nixpkgs.nixlore.dev>
In-Reply-To: <14366@nixpkgs.nixlore.dev>
References: <14366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14366#issuecomment-204390008
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Soup is necessary for gnome-maps: https://github.com/GNOME/gnome-maps/search?utf8=%E2%9C%93&q=soup
It builds because it's javascript, but then at runtime it wouldn't work. Perhaps the patch needs to be updated.
