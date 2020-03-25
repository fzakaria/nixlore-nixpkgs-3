From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-babel: 0.12.2 -> 1.0.0
Date: Wed, 25 Mar 2020 19:05:50 +0000
Message-ID: <83314.r381453443@nixpkgs.nixlore.dev>
In-Reply-To: <83314@nixpkgs.nixlore.dev>
References: <83314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83314#pullrequestreview-381453443
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please fix the `flask-appbuilder` package regression

```
[22 built (2 failed), 535 copied (2413.1 MiB), 572.1 MiB DL]
error: build of '/nix/store/1izz1yi651i211ri97h9pjyaw8sip4is-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/83314
4 package failed to build:
apache-airflow python37Packages.flask-appbuilder python38Packages.apache-airflow python38Packages.flask-appbuilder

8 package built:
python27Packages.flask-babel python27Packages.ihatemoney python37Packages.flask-babel python37Packages.ihatemoney python38Packages.flask-babel python38Packages.ihatemoney sage sageWithDoc
```
