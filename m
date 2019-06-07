From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bloop: 1.2.5 -> 1.3.2
Date: Fri, 07 Jun 2019 09:39:46 +0000
Message-ID: <62812.c499823301@nixpkgs.nixlore.dev>
In-Reply-To: <62812@nixpkgs.nixlore.dev>
References: <62812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62812#issuecomment-499823301
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct command binary for the client is ./bloop the blp-client is the unwrapped version. Maybe it should not be in the bin directory. I do not know if there are any best practices around this.
