From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fractal Missing libsecret Dependency
Date: Thu, 27 May 2021 13:55:58 +0000
Message-ID: <88094.c849656115@nixpkgs.nixlore.dev>
In-Reply-To: <88094@nixpkgs.nixlore.dev>
References: <88094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88094#issuecomment-849656115
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are we sure about that?

At the moment, fractal is not able to persist my account credential across restarts. Having to fill the server name/matrix id/password every time I log in a a bit annoying.

This error message is all I get in stdout/stderr.

--------------------------

Edit:

From stderr:
```
fractal_gtk::appop::login: Can't store the token using libsecret
```

There's definitely something wrong around libsecret.
