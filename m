From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qscintilla and dependencies are marked broken on stable
Date: Sun, 10 Nov 2019 13:33:39 +0000
Message-ID: <73148.c552195263@nixpkgs.nixlore.dev>
In-Reply-To: <73148@nixpkgs.nixlore.dev>
References: <73148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73148#issuecomment-552195263
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix Thank you very much!

It seems to be a cherry-pick/rebase issue. The line where you add the patch is backported but the line where you remove the broken attribute isn‘t.
