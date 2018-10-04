From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Customising path to executable in .desktop file
Date: Thu, 04 Oct 2018 07:01:28 +0000
Message-ID: <47685.c426907273@nixpkgs.nixlore.dev>
In-Reply-To: <47685@nixpkgs.nixlore.dev>
References: <47685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47685#issuecomment-426907273
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change to: ```exec = "@out@/bin/minecraft";```

And then use ```substituteInPlace --subst-var``` on the .desktop file.
