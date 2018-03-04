From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On system with nsscache required "cannot find name for user"
Date: Sun, 04 Mar 2018 18:26:12 +0000
Message-ID: <36297.c370251402@nixpkgs.nixlore.dev>
In-Reply-To: <36297@nixpkgs.nixlore.dev>
References: <36297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36297#issuecomment-370251402
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was the suggestion; i.e. to enable NSCD as a system service from your distro. In fact if you do that, you don't even need to package nsscache at all and just use the version from your distro.
