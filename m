From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox lacks /share/applications/
Date: Sun, 13 Dec 2015 16:55:02 +0000
Message-ID: <11588.c164277059@nixpkgs.nixlore.dev>
In-Reply-To: <11588@nixpkgs.nixlore.dev>
References: <11588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11588#issuecomment-164277059
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or the wrapper can use an empty plugin list by default, if none are really needed for the application to run. We could also provide `app.unwrapped` for those who really want an unwrapped version, etc. &ndash; there are many ways of doing it...
