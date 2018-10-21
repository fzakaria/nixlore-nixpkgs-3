From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Sun, 21 Oct 2018 20:54:14 +0000
Message-ID: <40706.c431703073@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-431703073
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice that QVirtualKeyboardPlugin suffers of the same problem as qtimageformats. I didn't explore what else.
Are you sure the macro is supposed to be internal to Qt5Gui? The schema seems to show the opposite.
