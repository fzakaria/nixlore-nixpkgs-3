From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: package(s) fail trying to move to /share/man/man
Date: Fri, 30 Oct 2015 07:57:50 +0000
Message-ID: <10691.c152453651@nixpkgs.nixlore.dev>
In-Reply-To: <10691@nixpkgs.nixlore.dev>
References: <10691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10691#issuecomment-152453651
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the instructions on #10663, after I updated Nix itself from Git head (while continuing to delete `/share/man`), the problem was gone.
