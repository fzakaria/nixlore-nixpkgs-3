From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: update to latest version
Date: Tue, 22 Oct 2013 18:50:15 +0000
Message-ID: <1111.c26830704@nixpkgs.nixlore.dev>
In-Reply-To: <1111@nixpkgs.nixlore.dev>
References: <1111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1111#issuecomment-26830704
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to master, thanks! To make it run I had to give spotify a libudev.so.0. We don't have that in nixpkgs (AFAICS) so I made a symlink from libudev.so.1. Not sure how safe that is... But it works, music is playing :-)
