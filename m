From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samba (nmbd) 4.3.11 crashes
Date: Tue, 27 Sep 2016 21:06:23 +0000
Message-ID: <19013.c249998747@nixpkgs.nixlore.dev>
In-Reply-To: <19013@nixpkgs.nixlore.dev>
References: <19013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19013#issuecomment-249998747
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading tevent to 0.9.29 makes samba work again.

@edolstra Should I downgrade tevent globally or add the 0.9.29 version along the current and make samba depend on that?
