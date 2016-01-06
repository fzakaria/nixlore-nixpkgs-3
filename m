From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: Segfault on startup
Date: Wed, 06 Jan 2016 00:37:47 +0000
Message-ID: <12138.c169179075@nixpkgs.nixlore.dev>
In-Reply-To: <12138@nixpkgs.nixlore.dev>
References: <12138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12138#issuecomment-169179075
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try :
https://github.com/heydojo/nixpkgs/commit/d19ffe2f29f2b61d31fba12a4e4fb5156fda6106
the path to libstdc++ is missing in some of the binary files within ati-drivers.
The patch fixes it.
