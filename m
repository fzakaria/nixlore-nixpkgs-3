From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: init at 9.11.0
Date: Sun, 11 Sep 2016 17:41:24 +0000
Message-ID: <18507.c246193021@nixpkgs.nixlore.dev>
In-Reply-To: <18507@nixpkgs.nixlore.dev>
References: <18507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18507#issuecomment-246193021
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it really needs gcc, you could add it to the build environment on darwin. Otherwise, you might try patching the build to use the cc provided by the stdenv.
