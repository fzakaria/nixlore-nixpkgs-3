From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Sat, 08 Sep 2018 00:10:59 +0000
Message-ID: <44047.c419596627@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-419596627
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any particular reason for using the major.minor only? Qt seems to dislike mis-matched libraries, at least going from higher to lower patch releases.

Qt *claims* that there is forward and backward binary compatibility along `Z`, if the version number is `X.Y.Z`. If you are seeing something different, I will defer to you; I learned long ago that everything they have to say about binary compatibility is an outright lie.

I have not had time to review this in depth, but the general principle seems sound to me. Thanks for tackling this!
