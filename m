From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Sun, 22 Mar 2020 16:45:43 +0000
Message-ID: <82422.c602237579@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-602237579
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar For me, Steam doesn't start failing until after the store/library views have opened. Not sure if the rest of the flow uses a different TLS mechanism (maybe cert pinning?).

Other flatpak apps like Discord seem to fail earlier. Maybe try that as a more convenient test case?
