From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set TZ environment variable?
Date: Wed, 22 Feb 2017 13:53:39 +0000
Message-ID: <23053.c281675024@nixpkgs.nixlore.dev>
In-Reply-To: <23053@nixpkgs.nixlore.dev>
References: <23053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23053#issuecomment-281675024
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that, if `/etc` is stored on an NFS filesystem, I can imagine `stat()` being a few orders of magnitude slower, having to contact the NFS server and all...
