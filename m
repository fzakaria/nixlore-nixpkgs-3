From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Tue, 12 Nov 2019 16:02:09 +0000
Message-ID: <73074.rc345293723@nixpkgs.nixlore.dev>
In-Reply-To: <73074.rc344411087@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.rc344411087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r345293723
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/pendulum-fix.patch b/pkgs/development/python-modules/apache-airflow/pendulum-fix.patch
> @@ -0,0 +1,41 @@
> +diff --git a/airflow/settings.py b/airflow/settings.py

There was one that was stalled: https://github.com/apache/airflow/pull/4507

I will create a new one.
