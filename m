From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] pythonPackages.apache-airflow: init at 1.10.3
Date: Fri, 19 Jul 2019 01:28:54 +0000
Message-ID: <65026.c513053919@nixpkgs.nixlore.dev>
In-Reply-To: <65026@nixpkgs.nixlore.dev>
References: <65026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65026#issuecomment-513053919
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-review pr 65026` [1](https://github.com/Mic92/nix-review)

  35 package were build:
- apache-airflow (python37Packages.apache-airflow)
  - python27Packages.apache-airflow (python37Packages.apache-airflow)
  - python27Packages.apispec (python37Packages.apache-airflow)
  - python27Packages.croniter (python37Packages.apache-airflow)
  - python27Packages.flask-admin (python37Packages.apache-airflow)
  - python27Packages.flask-appbuilder (python37Packages.apache-airflow)
  - python27Packages.flask-babelex (python37Packages.apache-airflow)
  - python27Packages.flask-mongoengine (python37Packages.apache-airflow)
  - python27Packages.flask-openid (python37Packages.apache-airflow)
  - python27Packages.json-merge-patch (python37Packages.apache-airflow)
  - python27Packages.marshmallow-enum (python37Packages.apache-airflow)
  - python27Packages.mongoengine (python37Packages.apache-airflow)
  - python27Packages.openapi-spec-validator (python37Packages.apache-airflow)
  - python27Packages.prance (python37Packages.apache-airflow)
  - python27Packages.prison (python37Packages.apache-airflow)
  - python27Packages.python-openid (python37Packages.apache-airflow)
  - python27Packages.sqlalchemy-citext (python37Packages.apache-airflow)
  - python27Packages.sqlalchemy-utils (python37Packages.apache-airflow)
  - python27Packages.wtf-peewee (python37Packages.apache-airflow)
  - python37Packages.apispec (python37Packages.apache-airflow)
  - python37Packages.croniter (python37Packages.apache-airflow)
  - python37Packages.flask-admin (python37Packages.apache-airflow)
  - python37Packages.flask-appbuilder (python37Packages.apache-airflow)
  - python37Packages.flask-babelex (python37Packages.apache-airflow)
  - python37Packages.flask-mongoengine (python37Packages.apache-airflow)
  - python37Packages.flask-openid (python37Packages.apache-airflow)
  - python37Packages.json-merge-patch (python37Packages.apache-airflow)
  - python37Packages.marshmallow-enum (python37Packages.apache-airflow)
  - python37Packages.mongoengine (python37Packages.apache-airflow)
  - python37Packages.openapi-spec-validator (python37Packages.apache-airflow)
  - python37Packages.prance (python37Packages.apache-airflow)
  - python37Packages.prison (python37Packages.apache-airflow)
  - python37Packages.sqlalchemy-citext (python37Packages.apache-airflow)
  - python37Packages.sqlalchemy-utils (python37Packages.apache-airflow)
  - python37Packages.wtf-peewee (python37Packages.apache-airflow)

@jonringer I agree it would be nice to get some unit tests working with apache-airflow. That way we have a better guarentee than `airflow version` worked. Looks like I can manually select some unit tests for example https://github.com/apache/airflow/blob/16d93c9e45e14179c7822fed248743f0c3fd935c/run_unit_tests.sh#L71. Do you have much experience with nose tests?
