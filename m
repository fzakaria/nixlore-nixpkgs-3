From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Huge font size in Anki 2.1
Date: Sat, 05 Jan 2019 22:47:39 +0000
Message-ID: <53464.c451698536@nixpkgs.nixlore.dev>
In-Reply-To: <53464@nixpkgs.nixlore.dev>
References: <53464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53464#issuecomment-451698536
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce the problem. One of the things that happened since 2.0.52 is the switch from pyqt4 to pyqt5. You might want to look into how you set your font sizes (DPI?).
