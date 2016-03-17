From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to properly setup a shared (home) printer?
Date: Thu, 17 Mar 2016 19:50:25 +0000
Message-ID: <13901.c198055080@nixpkgs.nixlore.dev>
In-Reply-To: <13901@nixpkgs.nixlore.dev>
References: <13901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13901#issuecomment-198055080
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add more experience: I've suceeded sharing a printer through CUPS to Linux clients recently. I've needed points 1-3 (without a certificate) and then opened CUPS administration on a client. It found the printer automagically through Avahi. Notice that I haven't found how to ask CUPS on Linux to get PPD from the server, so I set the server's printer type to raw queue. Maybe someone knows a solution or if it's possible at all?
