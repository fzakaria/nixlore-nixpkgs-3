From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Mon, 15 Oct 2018 20:06:20 +0000
Message-ID: <43133.c429994163@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-429994163
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce it but I'll apply your suggestion so you can test.

Weird, I can reproduce it every time with `-j8 -l8`. Here is the fix: https://gitlab.com/accounts-sso/libsignon-glib/merge_requests/20

> > Also do we need libgsignon-glib when elementary is abandoning it?
> 
> Yes. the gsignond plugins need it for now at least.

Which ones? I do not see it used in nixpkgs.
