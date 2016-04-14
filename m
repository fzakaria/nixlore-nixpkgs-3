From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: support running from systemd --user instance
Date: Thu, 14 Apr 2016 14:41:47 +0000
Message-ID: <14683.c209977403@nixpkgs.nixlore.dev>
In-Reply-To: <14683@nixpkgs.nixlore.dev>
References: <14683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14683#issuecomment-209977403
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the fix -- `systemd.services` was there two times. Typical merge conflict if you ask me, but please check that instance that I removed didn't contain anything which was not ported to your services.
