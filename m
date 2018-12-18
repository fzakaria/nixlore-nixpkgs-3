From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom is broken after update (channel 18.09 AND unstable)
Date: Tue, 18 Dec 2018 22:30:35 +0000
Message-ID: <52498.c448396095@nixpkgs.nixlore.dev>
In-Reply-To: <52498@nixpkgs.nixlore.dev>
References: <52498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52498#issuecomment-448396095
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

straced... it tries to connect to 52.202.62.235, which is zoom.
the same process also reads /etc/ssl/certs/ca-certificates.crt - `curl https://asd.zoom.us --resolve 'asd.zoom.us:443:52.202.62.235'` validates fine, which points to an issue within zoom app itself / Qt.

result: closing this ticket as a non issue :)
