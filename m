From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qt5: 5.9.3 -> 5.10.0
Date: Tue, 02 Jan 2018 12:46:51 +0000
Message-ID: <33297.c354759541@nixpkgs.nixlore.dev>
In-Reply-To: <33297@nixpkgs.nixlore.dev>
References: <33297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33297#issuecomment-354759541
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the Darwin build failure is fixed, I will merge this offline. I have an unmerged fix for a closure-size bug that will also apply here; I'll merge them together to avoid rebuilding the Qt-world twice.
