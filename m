From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Sat, 03 Aug 2019 20:31:09 +0000
Message-ID: <65625.c517952702@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-517952702
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl, Great, that seems to help. But it still fails with this error: 

```
  Could not find a version that satisfies the requirement jupyterlab-server~=1.0.0 (from jupyterlab==1.0.4) (from versions: )
No matching distribution found for jupyterlab-server~=1.0.0 (from jupyterlab==1.0.4)

```
