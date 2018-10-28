From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Sun, 28 Oct 2018 13:50:44 +0000
Message-ID: <40706.c433706996@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-433706996
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check my proposal here over release-18.03: https://github.com/NixOS/nixpkgs/compare/release-18.03...viric:qt5-fix-full-cmake?expand=1

It's simple, it works and keeps the separated store paths.

Maybe people would like a single patch file for qtbase, or a different patch file name, ... no idea. That's the easiest I could do.
