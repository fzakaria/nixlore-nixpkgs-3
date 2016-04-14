From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: support running from systemd --user instance
Date: Thu, 14 Apr 2016 14:35:42 +0000
Message-ID: <14683.c209973963@nixpkgs.nixlore.dev>
In-Reply-To: <14683@nixpkgs.nixlore.dev>
References: <14683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14683#issuecomment-209973963
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I get those errors with `syncthing` not enabled at all. I think that's because you define `systemd.services` two times. No idea why it complains about `environment.systemPackages`.
