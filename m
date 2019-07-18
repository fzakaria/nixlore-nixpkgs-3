From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] pythonPackages.apache-airflow: init at 1.10.3
Date: Thu, 18 Jul 2019 19:16:06 +0000
Message-ID: <65026.rc305075160@nixpkgs.nixlore.dev>
In-Reply-To: <65026.patch.907fe9c6eb76@nixpkgs.nixlore.dev>
References: <65026@nixpkgs.nixlore.dev> <65026.patch.907fe9c6eb76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65026#discussion_r305075160
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -0,0 +1,528 @@
> [...]
> +  # snowflake-sqlalchemy (>=1.1.0) ; extra == 'snowflake'
> +  # paramiko (>=2.1.1) ; extra == 'ssh'
> +  # pysftp (>=0.2.9) ; extra == 'ssh'
> +  # sshtunnel (<0.2,>=0.1.4) ; extra == 'ssh'
> +  # statsd (<4.0,>=3.0.1) ; extra == 'statsd'
> +  # vertica-python (>=0.5.1) ; extra == 'vertica'
> +  # hdfs[avro,dataframe,kerberos] (>=2.0.4) ; extra == 'webhdfs'
> +  # pywinrm (==0.2.2) ; extra == 'winrm'

O.o that's a lot of packages.....

you should really only have to concern yourself with whats defined in the setup.py of the apache-airflow package
