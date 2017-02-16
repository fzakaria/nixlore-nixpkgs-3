From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'mail' from mailutils hardcodes /usr/sbin/sendmail
Date: Thu, 16 Feb 2017 21:21:04 +0000
Message-ID: <21008.c280464451@nixpkgs.nixlore.dev>
In-Reply-To: <21008@nixpkgs.nixlore.dev>
References: <21008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21008#issuecomment-280464451
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mogria: I'd go for $PATH lookup at runtime.
