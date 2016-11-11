From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: Fixed typo preventing clamd service from starting
Date: Fri, 11 Nov 2016 09:59:13 +0000
Message-ID: <20304.c259922944@nixpkgs.nixlore.dev>
In-Reply-To: <20304@nixpkgs.nixlore.dev>
References: <20304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20304#issuecomment-259922944
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I can confirm this behaviour on master. The regular clamav store path does have sbin as a symlink, though.
