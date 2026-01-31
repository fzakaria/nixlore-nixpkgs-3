From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs: mount: No such file or directory
Date: Sat, 31 Jan 2026 17:23:03 +0000
Message-ID: <27574.c3828867048@nixpkgs.nixlore.dev>
In-Reply-To: <27574@nixpkgs.nixlore.dev>
References: <27574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27574#issuecomment-3828867048
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stapelberg, if they do it won't be for long: ecryptfs has been deprecated in unstable and therefore won't be in the next stable release: #479934

Recommend migrating to fscrypt.

(Big fan of i3 btw)
