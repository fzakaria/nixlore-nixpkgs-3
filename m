From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Mon, 22 Oct 2018 20:28:18 +0000
Message-ID: <40706.c431972019@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-431972019
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By schema I only meant that the pattern they follow does not take that macro as internal to Qt5Gui. So maybe that's how it should work. :)
What about patching that cmake file at qt env time so it points to the env directory?
