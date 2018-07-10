From: "jlelse" <jlelse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it possible to add / mount writable directory to package?
Date: Tue, 10 Jul 2018 05:18:13 +0000
Message-ID: <43251.c403703285@nixpkgs.nixlore.dev>
In-Reply-To: <43251@nixpkgs.nixlore.dev>
References: <43251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43251#issuecomment-403703285
X-GitHub-Login: jlelse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best thing would be to have an option to create this symlink to a writable directory, so that you can just use the extpack download and install it like on other platforms too, no wasted energy to compile everything again.
