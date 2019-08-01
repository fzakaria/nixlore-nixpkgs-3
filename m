From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Thu, 01 Aug 2019 04:10:04 +0000
Message-ID: <65625.c517110931@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-517110931
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Do you know how I can do that? I tried adding `  propagatedBuildInputs = [ jupyterlab_server notebook ];` but I get: `error: undefined variable 'jupyterlab_server' ...`

I think I have to import that variable somehow, but I don't know how.
