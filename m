From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x42-plugins: do not know how to unpack source archive
Date: Wed, 19 Jul 2017 19:05:52 +0000
Message-ID: <20950.c316485946@nixpkgs.nixlore.dev>
In-Reply-To: <20950@nixpkgs.nixlore.dev>
References: <20950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20950#issuecomment-316485946
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@x42 The error is intermittent. 
The build environment is the same each time, so the software to unpack is present.
The ``sha256 `` sum is checked each time, directly after the download, and never errors.

This error has been occurring on and of trough many versions of your plugins.
AFAIK it has never happened on other packages.
