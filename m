From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cal --color doesn't show any colours
Date: Sun, 22 May 2016 13:41:09 +0000
Message-ID: <15616.c220833063@nixpkgs.nixlore.dev>
In-Reply-To: <15616@nixpkgs.nixlore.dev>
References: <15616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15616#issuecomment-220833063
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me in XTerm (from Arch Linux) but not in urxvt.  The latter is due to a missing terminfo for urxvt, which is expected since it doesn't come with ncurses but would need explicit configuration. I don't know why gnome-terminal or Konsole wouldn't work, though...
