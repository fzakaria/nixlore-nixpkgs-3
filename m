From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to run singularity as non-root user because of the privilege to operate /dev/loop*
Date: Mon, 05 Nov 2018 02:16:14 +0000
Message-ID: <49683.c435735179@nixpkgs.nixlore.dev>
In-Reply-To: <49683@nixpkgs.nixlore.dev>
References: <49683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49683#issuecomment-435735179
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But *-suid's are not called through $PATH, even security.wrappers cannot solve this problem.
