From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: support running from systemd --user instance
Date: Thu, 14 Apr 2016 14:02:19 +0000
Message-ID: <14683.c209957725@nixpkgs.nixlore.dev>
In-Reply-To: <14683@nixpkgs.nixlore.dev>
References: <14683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14683#issuecomment-209957725
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm now seeing errors due to systemPackages being defined several times. @peterhoeg  @rnhmjoj How exactly did you test this?
