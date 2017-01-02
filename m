From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify segfault
Date: Mon, 02 Jan 2017 17:29:12 +0000
Message-ID: <21394.c269999656@nixpkgs.nixlore.dev>
In-Reply-To: <21394@nixpkgs.nixlore.dev>
References: <21394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21394#issuecomment-269999656
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Googling for the error I came across this: https://community.spotify.com/t5/Desktop-Linux-Windows-Web-Player/Error-quot-Could-not-load-cef-extensions-pak-quot/td-p/1307619

The `cef_extensions.pak` file is from `chromium embedded framework`.
