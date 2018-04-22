From: "benkolera" <benkolera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Wrapper & Chromium have a very limited mime type list
Date: Sun, 22 Apr 2018 01:49:55 +0000
Message-ID: <37366.c383348170@nixpkgs.nixlore.dev>
In-Reply-To: <37366@nixpkgs.nixlore.dev>
References: <37366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37366#issuecomment-383348170
X-GitHub-Login: benkolera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend closing this ticket. Relying on the browser to do mime type detection was flakey on pretty much every operating system so we just removed it entirely and went for a simple extension check.
