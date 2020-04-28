From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox no WebGL on Intel hardware: FEATURE_FAILURE_GLXTEST_FAILED
Date: Tue, 28 Apr 2020 17:30:54 +0000
Message-ID: <81514.c620748988@nixpkgs.nixlore.dev>
In-Reply-To: <81514@nixpkgs.nixlore.dev>
References: <81514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81514#issuecomment-620748988
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we reopen this? I am experiencing this exact issue on 20.3 using the `firefox` package

![image](https://user-images.githubusercontent.com/628387/80518525-d88d8e00-8986-11ea-9e07-fff7d15e32dd.png)


Firefox is installed through `environment.systemPackages = [ pkgs.firefox ];`
