From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox doesn't use a hash to verify its installer download
Date: Tue, 25 Jun 2019 02:42:02 +0000
Message-ID: <62108.c505256498@nixpkgs.nixlore.dev>
In-Reply-To: <62108@nixpkgs.nixlore.dev>
References: <62108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62108#issuecomment-505256498
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because dropbox will update itself anyway there is no point having to manually update the list of checksums - the version you are running 5 minutes after you installed dropbox will not be the same.
