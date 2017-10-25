From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot start Dropbox due to missing libXert
Date: Wed, 25 Oct 2017 11:10:30 +0000
Message-ID: <15356.c339295543@nixpkgs.nixlore.dev>
In-Reply-To: <15356@nixpkgs.nixlore.dev>
References: <15356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15356#issuecomment-339295543
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we may need to switch to using an FHS user environment for Dropbox in Nixpkgs, because I can't seem to get the latest version working any other way. ☹️
