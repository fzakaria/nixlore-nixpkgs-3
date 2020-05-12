From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.flask_login: 0.4.1 -> 0.5.0
Date: Tue, 12 May 2020 18:18:49 +0000
Message-ID: <87327.r410305135@nixpkgs.nixlore.dev>
In-Reply-To: <87327@nixpkgs.nixlore.dev>
References: <87327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87327#pullrequestreview-410305135
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

causes several regressions:
```
https://github.com/NixOS/nixpkgs/pull/87327
5 packages failed to build:
apache-airflow octoprint python37Packages.flask-appbuilder python38Packages.apache-airflow python38Packages.flask-appbuilder

4 packages built:
flexget python27Packages.flask_login python37Packages.flask_login python38Packages.flask_login
```
