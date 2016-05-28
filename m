From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt libraries shouldn't end up in system-path
Date: Sat, 28 May 2016 12:36:45 +0000
Message-ID: <15498.c222306385@nixpkgs.nixlore.dev>
In-Reply-To: <15498@nixpkgs.nixlore.dev>
References: <15498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15498#issuecomment-222306385
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay! Sounds nice, what do you think of patching Qt to search plugins in `/run/current-system/sw/lib/qt${major}.${minor}` (or alike)?
